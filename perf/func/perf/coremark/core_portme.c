#include <stdarg.h>

#include "coremark.h"
#include "perf_soc.h"

extern int coremark_upstream_main(void);

volatile ee_s32 seed1_volatile;
volatile ee_s32 seed2_volatile;
volatile ee_s32 seed3_volatile = 0x66;
volatile ee_s32 seed4_volatile;
volatile ee_s32 seed5_volatile;
ee_u32 default_num_contexts = 1;

static CORE_TICKS started_at;
static CORE_TICKS stopped_at;
static uint64_t cycles_started_at;
static uint64_t cycles_stopped_at;
static int simulation_mode;

static struct {
    uint32_t iterations;
    uint16_t seed, list, matrix, state;
    int validated;
} result;

static void call_coremark_main(void)
{
    (void)coremark_upstream_main();
}

void start_time(void)
{
    started_at = MMIO(TIMER_ADDR);
    cycles_started_at = perf_read_cycles();
    if (simulation_mode)
        perf_set_trace(1);
}

void stop_time(void)
{
    if (simulation_mode)
        perf_set_trace(0);
    cycles_stopped_at = perf_read_cycles();
    stopped_at = MMIO(TIMER_ADDR);
}

CORE_TICKS get_time(void)
{
    return stopped_at - started_at;
}

static uint64_t get_cycles(void)
{
    return cycles_stopped_at - cycles_started_at;
}

secs_ret time_in_secs(CORE_TICKS ticks)
{
    return ticks / PERF_TIMER_HZ;
}

void portable_init(core_portable *port, int *argc, char *argv[])
{
    (void)argc;
    (void)argv;
    port->portable_id = 1;
    result.iterations = 0;
    result.seed = 0;
    result.list = 0;
    result.matrix = 0;
    result.state = 0;
    result.validated = 0;
}

void portable_fini(core_portable *port)
{
    port->portable_id = 0;
}

static int starts_with(const char *text, const char *prefix)
{
    while (*prefix != '\0') {
        if (*text++ != *prefix++)
            return 0;
    }
    return 1;
}

/* Capture the result fields from the pinned upstream driver without a libc. */
int ee_printf(const char *format, ...)
{
    va_list args;
    va_start(args, format);
    if (starts_with(format, "Iterations       : ")) {
        result.iterations = va_arg(args, unsigned long);
    } else if (starts_with(format, "seedcrc ")) {
        result.seed = va_arg(args, int);
    } else if (starts_with(format, "[%d]crclist ")) {
        (void)va_arg(args, int);
        result.list = va_arg(args, int);
    } else if (starts_with(format, "[%d]crcmatrix ")) {
        (void)va_arg(args, int);
        result.matrix = va_arg(args, int);
    } else if (starts_with(format, "[%d]crcstate ")) {
        (void)va_arg(args, int);
        result.state = va_arg(args, int);
    } else if (starts_with(format, "Correct operation validated.")) {
        result.validated = 1;
    }
    va_end(args);
    return 0;
}

static uint32_t pack_crc(uint16_t high, uint16_t low)
{
    return ((uint32_t)high << 16) | low;
}

static int run_group(int validation)
{
    seed1_volatile = seed2_volatile = validation ? 0x3415 : 0;
    MMIO(CONFREG_CR0) = validation ? PERF_PHASE_VALIDATION : PERF_PHASE_PERFORMANCE;
    perf_call_bench(call_coremark_main);

    uint32_t seed_list = pack_crc(result.seed, result.list);
    uint32_t matrix_state = pack_crc(result.matrix, result.state);
    uint32_t ticks = get_time();
    uint64_t cycles = get_cycles();
    if (validation) {
        MMIO(CONFREG_CR3) = ticks;
        MMIO(CONFREG_CR6) = seed_list;
        MMIO(CONFREG_CR7) = matrix_state;
    } else {
        MMIO(CONFREG_CR1) = ticks;
        MMIO(CONFREG_CR2) = result.iterations;
        MMIO(CONFREG_CR4) = seed_list;
        MMIO(CONFREG_CR5) = matrix_state;
        MMIO(PERF_CYCLES_LO_ADDR) = (uint32_t)cycles;
        MMIO(PERF_CYCLES_HI_ADDR) = (uint32_t)(cycles >> 32);
    }

    if (ticks == 0 || cycles == 0 || result.iterations == 0)
        return 0;
    if (!simulation_mode && (!result.validated || time_in_secs(ticks) < 10))
        return 0;

    /* The short run skips the duration requirement only. */
    if (validation)
        return seed_list == UINT32_C(0x18f2e3c1) && matrix_state == UINT32_C(0x07478d84);
    return seed_list == UINT32_C(0xe9f5e714) && matrix_state == UINT32_C(0x1fd78e3a);
}

int perf_run_coremark(int simulation)
{
    simulation_mode = simulation;
    /* CoreMark calibrates the iteration count when seed 4 is zero. */
    seed4_volatile = simulation;
    int performance_ok = run_group(0);
    uint32_t performance_iterations = result.iterations;
    uint32_t performance_ticks = get_time();
    uint64_t performance_cycles = get_cycles();
    int validation_ok = run_group(1);

    if (performance_ok && validation_ok) {
        const uint64_t abs_scale = PERF_SCORE_DEC * PERF_TIMER_HZ;
        const uint64_t mhz_scale = PERF_SCORE_DEC * PERF_MHZ_HZ;
        if (performance_iterations <= (UINT64_MAX - performance_ticks / 2u) / abs_scale &&
            performance_iterations <= (UINT64_MAX - performance_cycles / 2u) / mhz_scale) {
            uint64_t abs_score = (abs_scale * performance_iterations + performance_ticks / 2u)
                                 / performance_ticks;
            uint64_t per_mhz_score = (mhz_scale * performance_iterations + performance_cycles / 2u)
                                     / performance_cycles;
            if (abs_score <= 99999999u && per_mhz_score <= 99999999u) {
                return perf_finish_pass(perf_decimal_digits((uint32_t)abs_score),
                                        perf_decimal_digits((uint32_t)per_mhz_score),
                                        simulation);
            }
        }
    }

    return perf_finish_fail();
}
