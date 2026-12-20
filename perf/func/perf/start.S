#include "regdef.h"
#include "perf_soc.h"

    .section .text.start, "ax"
    .globl _start
_start:
    la.local t0, exception
    csrwr    t0, csr_eentry
    la.local t0, exception
    csrwr    t0, csr_tlbrentry

    /* PLV0 window for cached RAM and uncached CONFREG. */
    li.w     t0, 0x00000011
    csrwr    t0, csr_dmw0
    li.w     t0, 0xa0000001
    csrwr    t0, csr_dmw1
    li.w     t0, 0x10
    csrwr    t0, csr_crmd

    la.local sp, __stack_top

    /* Restore pristine .data from the read-only image so FPGA resets stay clean. */
    la.local t0, __data_start
    la.local t1, __data_end
    la.local t2, __data_load
copy_data:
    beq      t0, t1, clear_bss_init
    ld.w     t3, t2, 0
    st.w     t3, t0, 0
    addi.w   t0, t0, 4
    addi.w   t2, t2, 4
    b        copy_data

clear_bss_init:
    la.local t0, __bss_start
    la.local t1, __bss_end
clear_bss:
    beq      t0, t1, enter_c
    st.w     zero, t0, 0
    addi.w   t0, t0, 4
    b        clear_bss

enter_c:
    bl       perf_run
    b        test_finish

    .section .text.finish, "ax"
test_finish:
    /* The reference testbench stops here and records the final phase in a0. */
    move     a0, a0
halt:
    b        halt

    .section .text.exception, "ax"
    .balign 64
exception:
    csrrd    t0, csr_era
    li.w     t1, CONFREG_CR1
    st.w     t0, t1, 0
    csrrd    t0, csr_estat
    st.w     t0, t1, 16
    li.w     t0, PERF_PHASE_EXCEPTION
    st.w     t0, t1, -16
    li.w     t1, NUM_ADDR
    st.w     zero, t1, 0
    li.w     t1, LED_ADDR
    li.w     t0, PERF_LED_FAIL
    st.w     t0, t1, 0
    li.w     a0, PERF_PHASE_EXCEPTION
    b        test_finish

    .section .text.perf_set_trace, "ax"
    .globl perf_set_trace
    .type perf_set_trace, @function
perf_set_trace:
    /* Use the same CONFREG access sequence as the functional tests. */
    li.w     t0, OPEN_TRACE_ADDR
    li.w     t1, CONFREG_NULL
    st.w     zero, t1, 0
    st.w     zero, t1, 0
    st.w     a0, t0, 0
    st.w     zero, t1, 0
    st.w     zero, t1, 0
    ld.w     zero, t1, 0
    ld.w     t0, t0, 0
    jirl     zero, ra, 0
    .size perf_set_trace, . - perf_set_trace

    .section .text.perf_call_bench, "ax"
    .globl perf_call_bench
    .type perf_call_bench, @function
perf_call_bench:
    /* Keep the caller's timing values out of the benchmark's saved registers. */
    addi.w   sp, sp, -48
    st.w     ra, sp, 0
    st.w     fp, sp, 4
    st.w     s0, sp, 8
    st.w     s1, sp, 12
    st.w     s2, sp, 16
    st.w     s3, sp, 20
    st.w     s4, sp, 24
    st.w     s5, sp, 28
    st.w     s6, sp, 32
    st.w     s7, sp, 36
    st.w     s8, sp, 40

    move     fp, zero
    move     s0, zero
    move     s1, zero
    move     s2, zero
    move     s3, zero
    move     s4, zero
    move     s5, zero
    move     s6, zero
    move     s7, zero
    move     s8, zero
    jirl     ra, a0, 0

    ld.w     ra, sp, 0
    ld.w     fp, sp, 4
    ld.w     s0, sp, 8
    ld.w     s1, sp, 12
    ld.w     s2, sp, 16
    ld.w     s3, sp, 20
    ld.w     s4, sp, 24
    ld.w     s5, sp, 28
    ld.w     s6, sp, 32
    ld.w     s7, sp, 36
    ld.w     s8, sp, 40
    addi.w   sp, sp, 48
    jirl     zero, ra, 0
    .size perf_call_bench, . - perf_call_bench

    .section .text.perf_read_cycles, "ax"
    .globl perf_read_cycles
    .type perf_read_cycles, @function
perf_read_cycles:
    /* Atomic 64-bit read of LoongArch32R Stable Counter into (a1:a0). */
    rdcntvh.w t0
    rdcntvl.w a0
    rdcntvh.w a1
    bne       t0, a1, perf_read_cycles
    jirl      zero, ra, 0
    .size perf_read_cycles, . - perf_read_cycles
