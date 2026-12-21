#include "perf_soc.h"

uint32_t perf_decimal_digits(uint32_t value)
{
    uint32_t packed = 0;
    for (unsigned shift = 0; shift < 32; shift += 4) {
        packed |= (value % 10u) << shift;
        value /= 10u;
    }
    return packed;
}

static uint32_t perf_read_display_mode(void)
{
    /* switch[7] is active-low: 1 (up) -> absolute score, 0 (down) -> per-MHz score. */
    return ((~MMIO(SWITCH_ADDR)) >> PERF_SWITCH_PER_MHZ_BIT) & 1u;
}

int perf_finish_pass(uint32_t abs_bcd, uint32_t per_mhz_bcd, int simulation)
{
    uint32_t show_per_mhz = perf_read_display_mode();
    MMIO(NUM_ADDR) = show_per_mhz ? per_mhz_bcd : abs_bcd;
    MMIO(CONFREG_CR0) = PERF_PHASE_PASS;
    MMIO(LED_ADDR) = PERF_LED_PASS;

    if (!simulation) {
        uint32_t last_mode = show_per_mhz;
        for (;;) {
            uint32_t cur_mode = perf_read_display_mode();
            if (cur_mode != last_mode) {
                MMIO(NUM_ADDR) = cur_mode ? per_mhz_bcd : abs_bcd;
                last_mode = cur_mode;
            }
        }
    }

    return PERF_PHASE_PASS;
}

int perf_finish_fail(void)
{
    MMIO(NUM_ADDR) = 0;
    MMIO(CONFREG_CR0) = PERF_PHASE_BAD_RESULT;
    MMIO(LED_ADDR) = PERF_LED_FAIL;
    return PERF_PHASE_BAD_RESULT;
}

int perf_run(void)
{
    perf_set_trace(0);
    MMIO(NUM_MONITOR_ADDR) = 0;
    MMIO(NUM_ADDR) = 0;
    MMIO(CONFREG_CR0) = 0;
    MMIO(CONFREG_CR1) = 0;
    MMIO(CONFREG_CR2) = 0;
    MMIO(CONFREG_CR3) = 0;
    MMIO(CONFREG_CR4) = 0;
    MMIO(CONFREG_CR5) = 0;
    MMIO(CONFREG_CR6) = 0;
    MMIO(CONFREG_CR7) = 0;
    MMIO(PERF_CYCLES_LO_ADDR) = 0;
    MMIO(PERF_CYCLES_HI_ADDR) = 0;
    MMIO(LED_ADDR) = PERF_LED_RUNNING;

    int simulation = (int)(MMIO(SIMU_FLAG_ADDR) & 1u);
    /* Switches are active-low on board: switch[6:0] selects benchmark, switch[7] selects display. */
    uint32_t bench_id = (~MMIO(SWITCH_ADDR)) & PERF_SWITCH_BENCH_MASK;

    switch (bench_id) {
    case PERF_BENCH_COREMARK:
        return perf_run_coremark(simulation);
    case PERF_BENCH_DHRYSTONE:
        return perf_run_dhrystone(simulation);
    default:
        return perf_finish_fail();
    }
}
