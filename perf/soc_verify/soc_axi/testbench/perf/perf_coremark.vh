// CoreMark performance benchmark checker (included by perf_monitor.v)
`define PERF_TRACE_COREMARK_FILE "../../../../../../../../gettrace/golden_trace_coremark.txt"

task perf_coremark_open_trace;
    begin
        trace_ref = $fopen(`PERF_TRACE_COREMARK_FILE, "r");
        if (trace_ref == 0)
            trace_ref = $fopen(`PERF_TRACE_FALLBACK_FILE, "r");
        if (trace_ref == 0)
            $fatal(1, "Missing CoreMark golden trace; run make -C gettrace verilator-perf");
    end
endtask

task perf_coremark_print_begin;
    begin
        $display("Perf Test Begin: CoreMark (bench=0, display=%0d, switch=0x%02h)",
                 perf_display, sim_switch);
    end
endtask

task perf_coremark_check_crc;
    input [8*32-1:0] label;
    input [15:0] actual, expected;
    begin
        if (actual !== expected)
            $fatal(1, "CoreMark %0s CRC mismatch: got %04h, expected %04h", label, actual, expected);
    end
endtask

task perf_coremark_verify;
    input [63:0] perf_cycles;
    input [63:0] tb_perf_cycles;
    reg [63:0] abs_score;
    reg [63:0] per_mhz_score;
    begin
        perf_coremark_check_crc("performance seed",   cr4[31:16], 16'he9f5);
        perf_coremark_check_crc("performance list",   cr4[15:0],  16'he714);
        perf_coremark_check_crc("performance matrix", cr5[31:16], 16'h1fd7);
        perf_coremark_check_crc("performance state",  cr5[15:0],  16'h8e3a);
        perf_coremark_check_crc("validation seed",    cr6[31:16], 16'h18f2);
        perf_coremark_check_crc("validation list",    cr6[15:0],  16'he3c1);
        perf_coremark_check_crc("validation matrix",  cr7[31:16], 16'h0747);
        perf_coremark_check_crc("validation state",   cr7[15:0],  16'h8d84);

        if (iterations !== 32'd1 || timer_reads != 4 || performance_ticks == 0 ||
            validation_ticks == 0 || performance_ticks !== timer_samples[1] - timer_samples[0] ||
            validation_ticks !== timer_samples[3] - timer_samples[2])
            $fatal(1, "CoreMark invalid timing: iterations=%0d ticks=%0d/%0d timer reads=%0d",
                   iterations, performance_ticks, validation_ticks, timer_reads);

        perf_check_common_pass("CoreMark", perf_cycles, tb_perf_cycles);

        abs_score     = (64'd10_000_000_000 * iterations + performance_ticks / 2) / performance_ticks;
        per_mhz_score = (64'd100_000_000 * iterations + perf_cycles / 2) / perf_cycles;
        check_bcd_display(perf_display ? per_mhz_score : abs_score);
        verify_trace_completion;

        $display("");
        $display("==============================================================");
        $display("  [PERF TEST PASS] CoreMark");
        $display("--------------------------------------------------------------");
        $display("  CoreMark/MHz : %0d.%02d CoreMark/MHz  (rdcntv=%0d cycles, tb=%0d cycles)",
                 per_mhz_score / 100, per_mhz_score % 100, perf_cycles, tb_perf_cycles);
        $display("  Score @100MHz: %0d.%02d iterations/s  (ticks=%0d/%0d, iterations=%0d)",
                 abs_score / 100, abs_score % 100, performance_ticks, validation_ticks, iterations);
        if (perf_display)
            $display("  7-Seg (BCD)  : 0x%08h (mode: CoreMark/MHz, switch[7]=0)", confreg_num_reg);
        else
            $display("  7-Seg (BCD)  : 0x%08h (mode: iterations/s, switch[7]=1)", confreg_num_reg);
        if (compared_rows > 0)
            $display("  Trace Check  : %0d matched writebacks, CRCs verified", compared_rows);
        else
            $display("  Trace Check  : skipped (OPEN_TRACE=0), CRCs verified");
        $display("  Sim Time     : %t", $time);
        $display("--------------------------------------------------------------");
        $display("CoreMark short simulation PASS: %0d matched writebacks, CRCs verified, cycles=%0d, ticks=%0d/%0d, score=%0d.%02d iterations/s, perf=%0d.%02d CoreMark/MHz, display=%08h",
                 compared_rows, perf_cycles, performance_ticks, validation_ticks,
                 abs_score / 100, abs_score % 100, per_mhz_score / 100, per_mhz_score % 100, confreg_num_reg);
        $display("----PASS!!!");
        $display("==============================================================");
        $display("");
    end
endtask
