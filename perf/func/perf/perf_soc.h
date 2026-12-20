#ifndef PERF_SOC_H
#define PERF_SOC_H

#include "cpu_cde.h"

/* 16-bit board LEDs are active-low (0 = on, 1 = off). */
#define PERF_LED_RUNNING 0xFFFE
#define PERF_LED_PASS    0xFFFD
#define PERF_LED_FAIL    0xFFFB

#define PERF_PHASE_PERFORMANCE  1
#define PERF_PHASE_VALIDATION   2
#define PERF_PHASE_PASS         3
#define PERF_PHASE_BAD_RESULT   4
#define PERF_PHASE_EXCEPTION    5

#define PERF_BENCH_COREMARK     0
#define PERF_BENCH_DHRYSTONE    1

#define PERF_SWITCH_BENCH_MASK  0x7Fu
#define PERF_SWITCH_PER_MHZ_BIT 7u

/* Unmapped confreg offsets snooped by soc_axi testbench (accepted cleanly by confreg). */
#define PERF_CYCLES_LO_ADDR     0xbfaf8080u
#define PERF_CYCLES_HI_ADDR     0xbfaf8090u

#ifndef __ASSEMBLER__
#include <stdint.h>

#define PERF_TIMER_HZ   UINT32_C(100000000)
#define PERF_SCORE_DEC  UINT64_C(100)
#define PERF_MHZ_HZ     UINT64_C(1000000)
#define MMIO(address)   (*(volatile uint32_t *)(uintptr_t)(address))

extern void perf_set_trace(int enabled);
extern void perf_call_bench(void (*entry)(void));
extern uint64_t perf_read_cycles(void);

uint32_t perf_decimal_digits(uint32_t value);
int perf_finish_pass(uint32_t abs_bcd, uint32_t per_mhz_bcd, int simulation);
int perf_finish_fail(void);

int perf_run_coremark(int simulation);
int perf_run_dhrystone(int simulation);
#endif

#endif
