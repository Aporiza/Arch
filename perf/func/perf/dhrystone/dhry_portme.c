#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>

#include "dhry.h"
#include "perf_soc.h"

#define DHRY_SIM_RUNS        UINT32_C(20)
#define DHRY_CALIBRATE_MIN   UINT32_C(10000)
#define DHRY_MAX_RUNS        UINT32_C(1000000000)

extern int dhry_upstream_main(void);

extern Rec_Pointer Ptr_Glob;
extern Rec_Pointer Next_Ptr_Glob;
extern int Int_Glob;
extern Boolean Bool_Glob;
extern char Ch_1_Glob;
extern char Ch_2_Glob;
extern int Arr_1_Glob[50];
extern int Arr_2_Glob[50][50];

static unsigned char dhry_heap[256] __attribute__((aligned(8)));
static size_t dhry_heap_used;

static int dhry_target_runs;
static int dhry_trace_this_run;
static int dhry_timing_phase;
static uint32_t dhry_started_at;
static uint32_t dhry_stopped_at;
static uint64_t dhry_cycles_started_at;
static uint64_t dhry_cycles_stopped_at;

static struct {
    int int_1;
    int int_2;
    int int_3;
    int enum_loc;
    char str_1[32];
    char str_2[32];
    int seen_mask;
} dhry_locals;

char *strcpy(char *dst, const char *src)
{
    char *out = dst;
    while ((*dst++ = *src++) != '\0') {
    }
    return out;
}

int strcmp(const char *lhs, const char *rhs)
{
    while (*lhs != '\0' && *lhs == *rhs) {
        lhs++;
        rhs++;
    }
    return (int)(unsigned char)*lhs - (int)(unsigned char)*rhs;
}

void *memcpy(void *dst, const void *src, size_t n)
{
    unsigned char *d = (unsigned char *)dst;
    const unsigned char *s = (const unsigned char *)src;
    while (n-- > 0)
        *d++ = *s++;
    return dst;
}

char *dhry_malloc(size_t size)
{
    size_t aligned = (size + 7u) & ~(size_t)7u;
    if (dhry_heap_used + aligned > sizeof(dhry_heap))
        return (char *)0;
    char *ptr = (char *)&dhry_heap[dhry_heap_used];
    dhry_heap_used += aligned;
    return ptr;
}

int dhry_scanf(const char *format, ...)
{
    (void)format;
    va_list args;
    va_start(args, format);
    int *out = va_arg(args, int *);
    if (out != (int *)0)
        *out = dhry_target_runs;
    va_end(args);
    return 1;
}

static int starts_with(const char *text, const char *prefix)
{
    while (*prefix != '\0') {
        if (*text++ != *prefix++)
            return 0;
    }
    return 1;
}

static void copy_bounded(char *dst, const char *src, size_t cap)
{
    size_t i = 0;
    if (cap == 0)
        return;
    while (i + 1 < cap && src[i] != '\0') {
        dst[i] = src[i];
        i++;
    }
    dst[i] = '\0';
}

/* Capture the local final values printed by unmodified dhry_1.c without libc. */
int dhry_printf(const char *format, ...)
{
    va_list args;
    va_start(args, format);
    if (starts_with(format, "Int_1_Loc:")) {
        dhry_locals.int_1 = va_arg(args, int);
        dhry_locals.seen_mask |= 1 << 0;
    } else if (starts_with(format, "Int_2_Loc:")) {
        dhry_locals.int_2 = va_arg(args, int);
        dhry_locals.seen_mask |= 1 << 1;
    } else if (starts_with(format, "Int_3_Loc:")) {
        dhry_locals.int_3 = va_arg(args, int);
        dhry_locals.seen_mask |= 1 << 2;
    } else if (starts_with(format, "Enum_Loc:")) {
        dhry_locals.enum_loc = va_arg(args, int);
        dhry_locals.seen_mask |= 1 << 3;
    } else if (starts_with(format, "Str_1_Loc:")) {
        copy_bounded(dhry_locals.str_1, va_arg(args, const char *), sizeof(dhry_locals.str_1));
        dhry_locals.seen_mask |= 1 << 4;
    } else if (starts_with(format, "Str_2_Loc:")) {
        copy_bounded(dhry_locals.str_2, va_arg(args, const char *), sizeof(dhry_locals.str_2));
        dhry_locals.seen_mask |= 1 << 5;
    }
    va_end(args);
    return 0;
}

long dhry_time(long *t)
{
    (void)t;
    if (dhry_timing_phase == 0) {
        dhry_timing_phase = 1;
        dhry_started_at = MMIO(TIMER_ADDR);
        dhry_cycles_started_at = perf_read_cycles();
        if (dhry_trace_this_run)
            perf_set_trace(1);
        /* Keep cycle-dependent timer values out of the traced benchmark body. */
        return 0;
    }
    if (dhry_trace_this_run)
        perf_set_trace(0);
    dhry_cycles_stopped_at = perf_read_cycles();
    dhry_stopped_at = MMIO(TIMER_ADDR);
    dhry_timing_phase = 2;
    /* Return < Too_Small_Time (2) so unmodified dhry_1.c skips float math. */
    return 1;
}

static void call_dhry_main(void)
{
    (void)dhry_upstream_main();
}

static uint32_t fnv1a_byte(uint32_t hash, uint8_t value)
{
    return (hash ^ value) * UINT32_C(16777619);
}

static uint32_t fnv1a_u32(uint32_t hash, uint32_t value)
{
    hash = fnv1a_byte(hash, (uint8_t)(value & 0xffu));
    hash = fnv1a_byte(hash, (uint8_t)((value >> 8) & 0xffu));
    hash = fnv1a_byte(hash, (uint8_t)((value >> 16) & 0xffu));
    hash = fnv1a_byte(hash, (uint8_t)((value >> 24) & 0xffu));
    return hash;
}

static uint32_t fnv1a_str(uint32_t hash, const char *text)
{
    while (*text != '\0')
        hash = fnv1a_byte(hash, (uint8_t)*text++);
    return fnv1a_byte(hash, 0u);
}

static uint32_t compute_dhry_checksum(uint32_t runs)
{
    uint32_t h = UINT32_C(2166136261);
    h = fnv1a_u32(h, (uint32_t)Int_Glob);
    h = fnv1a_u32(h, (uint32_t)Bool_Glob);
    h = fnv1a_byte(h, (uint8_t)Ch_1_Glob);
    h = fnv1a_byte(h, (uint8_t)Ch_2_Glob);
    h = fnv1a_u32(h, (uint32_t)Arr_1_Glob[8]);
    h = fnv1a_u32(h, (uint32_t)(Arr_2_Glob[8][7] - (int)runs));
    h = fnv1a_u32(h, (uint32_t)Ptr_Glob->Discr);
    h = fnv1a_u32(h, (uint32_t)Ptr_Glob->variant.var_1.Enum_Comp);
    h = fnv1a_u32(h, (uint32_t)Ptr_Glob->variant.var_1.Int_Comp);
    h = fnv1a_str(h, Ptr_Glob->variant.var_1.Str_Comp);
    h = fnv1a_u32(h, (uint32_t)Next_Ptr_Glob->Discr);
    h = fnv1a_u32(h, (uint32_t)Next_Ptr_Glob->variant.var_1.Enum_Comp);
    h = fnv1a_u32(h, (uint32_t)Next_Ptr_Glob->variant.var_1.Int_Comp);
    h = fnv1a_str(h, Next_Ptr_Glob->variant.var_1.Str_Comp);
    h = fnv1a_u32(h, (uint32_t)dhry_locals.int_1);
    h = fnv1a_u32(h, (uint32_t)dhry_locals.int_2);
    h = fnv1a_u32(h, (uint32_t)dhry_locals.int_3);
    h = fnv1a_u32(h, (uint32_t)dhry_locals.enum_loc);
    h = fnv1a_str(h, dhry_locals.str_1);
    h = fnv1a_str(h, dhry_locals.str_2);
    return h;
}

static int verify_dhry_result(uint32_t runs)
{
    if (Ptr_Glob == (Rec_Pointer)0 || Next_Ptr_Glob == (Rec_Pointer)0)
        return 0;
    if (Ptr_Glob->Ptr_Comp != Next_Ptr_Glob->Ptr_Comp)
        return 0;
    if (Int_Glob != 5 || Bool_Glob != 1 || Ch_1_Glob != 'A' || Ch_2_Glob != 'B')
        return 0;
    if (Arr_1_Glob[8] != 7 || Arr_2_Glob[8][7] != (int)(runs + 10u))
        return 0;
    if (Ptr_Glob->Discr != Ident_1 ||
        Ptr_Glob->variant.var_1.Enum_Comp != Ident_3 ||
        Ptr_Glob->variant.var_1.Int_Comp != 17 ||
        strcmp(Ptr_Glob->variant.var_1.Str_Comp, "DHRYSTONE PROGRAM, SOME STRING") != 0)
        return 0;
    if (Next_Ptr_Glob->Discr != Ident_1 ||
        Next_Ptr_Glob->variant.var_1.Enum_Comp != Ident_2 ||
        Next_Ptr_Glob->variant.var_1.Int_Comp != 18 ||
        strcmp(Next_Ptr_Glob->variant.var_1.Str_Comp, "DHRYSTONE PROGRAM, SOME STRING") != 0)
        return 0;
    if (dhry_locals.seen_mask != 0x3f ||
        dhry_locals.int_1 != 5 || dhry_locals.int_2 != 13 ||
        dhry_locals.int_3 != 7 || dhry_locals.enum_loc != Ident_2 ||
        strcmp(dhry_locals.str_1, "DHRYSTONE PROGRAM, 1'ST STRING") != 0 ||
        strcmp(dhry_locals.str_2, "DHRYSTONE PROGRAM, 2'ND STRING") != 0)
        return 0;
    return 1;
}

static uint32_t run_dhry_once(uint32_t runs, int trace_enabled, uint64_t *cycles_out)
{
    dhry_heap_used = 0;
    dhry_target_runs = (int)runs;
    dhry_trace_this_run = trace_enabled;
    dhry_timing_phase = 0;
    dhry_started_at = 0;
    dhry_stopped_at = 0;
    dhry_cycles_started_at = 0;
    dhry_cycles_stopped_at = 0;
    dhry_locals.seen_mask = 0;
    dhry_locals.str_1[0] = '\0';
    dhry_locals.str_2[0] = '\0';

    perf_call_bench(call_dhry_main);
    if (dhry_timing_phase != 2) {
        *cycles_out = 0;
        return 0;
    }
    *cycles_out = dhry_cycles_stopped_at - dhry_cycles_started_at;
    return dhry_stopped_at - dhry_started_at;
}

int perf_run_dhrystone(int simulation)
{
    MMIO(CONFREG_CR0) = PERF_PHASE_PERFORMANCE;
    MMIO(CONFREG_CR3) = PERF_BENCH_DHRYSTONE;

    uint32_t runs = simulation ? DHRY_SIM_RUNS : DHRY_CALIBRATE_MIN;
    uint32_t ticks = 0;
    uint64_t cycles = 0;

    if (simulation) {
        ticks = run_dhry_once(runs, 1, &cycles);
    } else {
        /* Calibrate until a probe takes >= 1 second, then scale to ~12 seconds. */
        while (1) {
            ticks = run_dhry_once(runs, 0, &cycles);
            if (ticks == 0 || cycles == 0)
                return perf_finish_fail();
            if (ticks >= PERF_TIMER_HZ || runs > DHRY_MAX_RUNS / 10u)
                break;
            runs *= 10u;
        }
        if (ticks < UINT32_C(10) * PERF_TIMER_HZ) {
            uint64_t target_ticks = UINT64_C(12) * PERF_TIMER_HZ;
            uint64_t scaled = ((uint64_t)runs * target_ticks + ticks - 1u) / ticks;
            if (scaled > DHRY_MAX_RUNS)
                scaled = DHRY_MAX_RUNS;
            runs = (uint32_t)scaled;
            ticks = run_dhry_once(runs, 0, &cycles);
        }
    }

    uint32_t checksum = (Ptr_Glob != (Rec_Pointer)0 && Next_Ptr_Glob != (Rec_Pointer)0)
                        ? compute_dhry_checksum(runs)
                        : 0u;
    MMIO(CONFREG_CR1) = ticks;
    MMIO(CONFREG_CR2) = runs;
    MMIO(CONFREG_CR4) = checksum;
    MMIO(PERF_CYCLES_LO_ADDR) = (uint32_t)cycles;
    MMIO(PERF_CYCLES_HI_ADDR) = (uint32_t)(cycles >> 32);

    if (ticks == 0 || cycles == 0 || runs == 0 || !verify_dhry_result(runs))
        return perf_finish_fail();
    if (!simulation && ticks < UINT32_C(10) * PERF_TIMER_HZ)
        return perf_finish_fail();

    /* Unified 8-digit BCD display with 2 fractional digits (x100):
     *   switch[7]=1: Dhrystones/s (x100)
     *   switch[7]=0: DMIPS/MHz    (x100, 1 DMIPS = 1757 Dhrystones/s)
     */
    const uint64_t abs_scale = PERF_SCORE_DEC * PERF_TIMER_HZ;
    const uint64_t mhz_scale = PERF_SCORE_DEC * PERF_MHZ_HZ;
    if (cycles <= UINT64_MAX / UINT64_C(1757)) {
        uint64_t dmips_denom = UINT64_C(1757) * cycles;
        if (runs <= (UINT64_MAX - ticks / 2u) / abs_scale &&
            runs <= (UINT64_MAX - dmips_denom / 2u) / mhz_scale) {
            uint64_t abs_score = (abs_scale * runs + ticks / 2u) / ticks;
            uint64_t per_mhz_score = (mhz_scale * runs + dmips_denom / 2u) / dmips_denom;
            if (abs_score <= 99999999u && per_mhz_score <= 99999999u) {
                return perf_finish_pass(perf_decimal_digits((uint32_t)abs_score),
                                        perf_decimal_digits((uint32_t)per_mhz_score),
                                        simulation);
            }
        }
    }

    return perf_finish_fail();
}
