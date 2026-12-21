// Dhrystone 2.1 performance benchmark checker (included by perf_monitor.v)
`define PERF_TRACE_DHRYSTONE_FILE "../../../../../../../../gettrace/golden_trace_dhrystone.txt"

task perf_dhrystone_open_trace;
    begin
        trace_ref = $fopen(`PERF_TRACE_DHRYSTONE_FILE, "r");
        if (trace_ref == 0)
            $fatal(1, "Missing golden_trace_dhrystone.txt; run make -C gettrace verilator-perf");
    end
endtask

task perf_dhrystone_print_begin;
    begin
        $display("Perf Test Begin: Dhrystone 2.1 (bench=1, display=%0d, switch=0x%02h)",
                 perf_display, sim_switch);
    end
endtask

task perf_dhrystone_verify;
    input [63:0] perf_cycles;
    input [63:0] tb_perf_cycles;
    reg [63:0] abs_score;
    reg [63:0] per_mhz_score;
    reg [63:0] abs_dmips;
    reg [63:0] dmips_denom;
    begin
        if (validation_ticks !== 32'd1)
            $fatal(1, "Dhrystone bench id mismatch in CR3: got %0d, expected 1", validation_ticks);
        if (cr4 !== 32'h50f29137)
            $fatal(1, "Dhrystone checksum mismatch: got %08h, expected 50f29137", cr4);
        if (iterations !== 32'd20 || timer_reads != 2 || performance_ticks == 0 ||
            performance_ticks !== timer_samples[1] - timer_samples[0])
            $fatal(1, "Dhrystone invalid timing: iterations=%0d ticks=%0d timer reads=%0d",
                   iterations, performance_ticks, timer_reads);

        perf_check_common_pass("Dhrystone", perf_cycles, tb_perf_cycles);

        abs_score     = (64'd10_000_000_000 * iterations + performance_ticks / 2) / performance_ticks;
        dmips_denom   = 64'd1757 * perf_cycles;
        per_mhz_score = (64'd100_000_000 * iterations + dmips_denom / 2) / dmips_denom;
        abs_dmips     = (abs_score + 64'd878) / 64'd1757;
        check_bcd_display(perf_display ? per_mhz_score : abs_score);
        verify_trace_completion;

        $display("");
        $display("==============================================================");
        $display("  [PERF TEST PASS] Dhrystone 2.1");
        $display("--------------------------------------------------------------");
        $display("  DMIPS/MHz    : %0d.%02d DMIPS/MHz     (rdcntv=%0d cycles, tb=%0d cycles)",
                 per_mhz_score / 100, per_mhz_score % 100, perf_cycles, tb_perf_cycles);
        $display("  Score @100MHz: %0d.%02d Dhrystones/s  (%0d.%02d DMIPS, ticks=%0d, runs=%0d)",
                 abs_score / 100, abs_score % 100, abs_dmips / 100, abs_dmips % 100,
                 performance_ticks, iterations);
        if (perf_display)
            $display("  7-Seg (BCD)  : 0x%08h (mode: DMIPS/MHz, switch[7]=0)", confreg_num_reg);
        else
            $display("  7-Seg (BCD)  : 0x%08h (mode: Dhrystones/s, switch[7]=1)", confreg_num_reg);
        if (compared_rows > 0)
            $display("  Trace Check  : %0d matched writebacks, checksum verified", compared_rows);
        else
            $display("  Trace Check  : skipped (OPEN_TRACE=0), checksum verified");
        $display("  Sim Time     : %t", $time);
        $display("--------------------------------------------------------------");
        $display("Dhrystone short simulation PASS: %0d matched writebacks, checksum verified, runs=%0d, cycles=%0d, ticks=%0d, score=%0d.%02d Dhrystones/s, perf=%0d.%02d DMIPS/MHz, display=%08h",
                 compared_rows, iterations, perf_cycles, performance_ticks,
                 abs_score / 100, abs_score % 100, per_mhz_score / 100, per_mhz_score % 100, confreg_num_reg);
        $display("----PASS!!!");
        $display("==============================================================");
        $display("");
    end
endtask
