`timescale 1ns / 1ps

// Common performance benchmark verification harness for soc_axi testbench.
// To add a new benchmark (e.g. bench id 2):
//   1. Add testbench/perf/perf_<name>.vh defining:
//        perf_<name>_open_trace
//        perf_<name>_print_begin
//        perf_<name>_verify(perf_cycles, tb_perf_cycles)
//   2. `include "perf_<name>.vh" below and register it in the 3 case(perf_bench) blocks.

`define PERF_TEST_META_FILE      "../../../../../../../../func/obj/test.meta"
`define PERF_TRACE_FALLBACK_FILE "../../../../../../../../gettrace/golden_trace.txt"

module perf_monitor #(
    parameter integer PERF_SIM_BENCH   = 0,
    parameter integer PERF_SIM_DISPLAY = 0,
    parameter [31:0]  END_PC           = 32'h1c000100
)(
    input  wire       clk,
    input  wire       resetn,
    output reg        cfg_ready  = 1'b0,
    output reg        perf_mode  = 1'b0,
    output reg [7 :0] sim_switch = 8'hff
);

integer perf_bench   = 0;
integer perf_display = 0;

// Snooped SoC / confreg signals from tb_top
wire [15:0] led               = tb_top.led;
wire [31:0] confreg_num_reg   = tb_top.soc_lite.u_confreg.num_data;
wire        open_trace        = tb_top.soc_lite.u_confreg.open_trace;
wire [31:0] debug_wb_pc       = tb_top.debug_wb_pc;
wire [3 :0] debug_wb_rf_we    = tb_top.debug_wb_rf_we;
wire [4 :0] debug_wb_rf_wnum  = tb_top.debug_wb_rf_wnum;
wire [31:0] debug_wb_rf_wdata = tb_top.debug_wb_rf_wdata;
wire [31:0] phase             = tb_top.soc_lite.u_confreg.cr0;
wire [31:0] performance_ticks = tb_top.soc_lite.u_confreg.cr1;
wire [31:0] iterations        = tb_top.soc_lite.u_confreg.cr2;
wire [31:0] validation_ticks  = tb_top.soc_lite.u_confreg.cr3;
wire [31:0] cr4               = tb_top.soc_lite.u_confreg.cr4;
wire [31:0] cr5               = tb_top.soc_lite.u_confreg.cr5;
wire [31:0] cr6               = tb_top.soc_lite.u_confreg.cr6;
wire [31:0] cr7               = tb_top.soc_lite.u_confreg.cr7;
wire        conf_we           = tb_top.soc_lite.u_confreg.conf_we;
wire [15:0] conf_addr_lo      = tb_top.soc_lite.u_confreg.conf_addr[15:0];
wire [31:0] conf_wdata        = tb_top.soc_lite.u_confreg.conf_wdata;
wire        conf_rvalid       = tb_top.soc_lite.u_confreg.rvalid;
wire        conf_rready       = tb_top.soc_lite.u_confreg.rready;
wire [31:0] conf_rdata        = tb_top.soc_lite.u_confreg.rdata;

// Trace comparison state (active only in perf_mode)
integer trace_ref       = 0;
integer trace_line      = 0;
integer compared_rows   = 0;
reg     trace_cmp_flag  = 0;
reg     dut_trace_armed = 0;
reg     ref_trace_armed = 0;
reg     ref_finished    = 0;
reg [31:0] ref_wb_pc;
reg [4 :0] ref_wb_rf_wnum;
reg [31:0] ref_wb_rf_wdata;

// Snooped runtime telemetry
reg [31:0] last_writeback_pc = 0;
reg [31:0] last_phase        = 0;
reg [31:0] timer_samples     [0:3];
reg [63:0] tb_cycle_count    = 0;
reg [63:0] tb_cycle_samples  [0:3];
reg [31:0] perf_cycles_lo    = 0;
reg [31:0] perf_cycles_hi    = 0;
integer    timer_reads       = 0;

// Common verification helpers used by per-benchmark checkers
task read_perf_reference;
    integer fields;
    reg enabled;
    begin
        trace_cmp_flag = 0;
        while (!trace_cmp_flag && !$feof(trace_ref)) begin
            fields = $fscanf(trace_ref, "%h %h %h %h", enabled,
                             ref_wb_pc, ref_wb_rf_wnum, ref_wb_rf_wdata);
            if (fields == 4) begin
                trace_line = trace_line + 1;
                if (ref_finished || (^{enabled, ref_wb_pc}) === 1'bx) begin
                    $fatal(1, "Invalid perf golden trace row %0d", trace_line);
                end else if (ref_wb_pc == END_PC) begin
                    if (!ref_trace_armed || {ref_wb_rf_wnum, ref_wb_rf_wdata} !== {5'd4, 32'd3})
                        $fatal(1, "Perf reference did not finish in PASS phase at trace row %0d", trace_line);
                    ref_finished = 1;
                end else if (!enabled) begin
                    // The first disabled row ends the reset-time trace prefix.
                    ref_trace_armed = 1;
                end else if (ref_trace_armed) begin
                    if ((^{ref_wb_rf_wnum, ref_wb_rf_wdata}) === 1'bx ||
                        ref_wb_rf_wnum == 0)
                        $fatal(1, "Invalid perf golden trace row %0d", trace_line);
                    trace_cmp_flag = 1;
                end
            end else if (fields > 0 || !$feof(trace_ref)) begin
                $fatal(1, "Malformed golden trace row %0d", trace_line + 1);
            end
        end
    end
endtask

task check_bcd_display;
    input [63:0] expected_score;
    reg [63:0] decimal_digits;
    reg [31:0] expected_digits;
    integer digit;
    begin
        expected_digits = 0;
        decimal_digits = expected_score;
        for (digit = 0; digit < 8; digit = digit + 1) begin
            expected_digits[digit * 4 +: 4] = decimal_digits % 10;
            decimal_digits = decimal_digits / 10;
        end
        if (decimal_digits != 0 || confreg_num_reg !== expected_digits)
            $fatal(1, "Perf seven-segment mismatch: got %08h, expected %08h",
                   confreg_num_reg, expected_digits);
    end
endtask

task verify_trace_completion;
    begin
        if (!dut_trace_armed)
            $fatal(1, "Perf firmware did not clear OPEN_TRACE after reset");
        if (trace_ref != 0) begin
            if (compared_rows == 0)
                $fatal(1, "Perf benchmark completed without any matched writebacks");
            read_perf_reference;
            if (trace_cmp_flag)
                $fatal(1, "Golden trace has unconsumed rows starting at row %0d PC=%08h", trace_line, ref_wb_pc);
            if (!ref_finished)
                $fatal(1, "Golden trace ended before the PASS writeback at %08h", END_PC);
            $fclose(trace_ref);
        end else begin
            $display("Perf trace comparison skipped (OPEN_TRACE)");
        end
    end
endtask

task check_perf_cycles;
    input [63:0] rdcntv_cycles;
    input [63:0] tb_cycles;
    begin
        if (rdcntv_cycles == 64'd0 || tb_cycles == 64'd0 ||
            rdcntv_cycles > tb_cycles || (tb_cycles - rdcntv_cycles) > 64'd2000)
            $fatal(1, "Perf Stable Counter mismatch: rdcntv=%0d cycles, tb_soc_clk=%0d cycles",
                   rdcntv_cycles, tb_cycles);
    end
endtask

task perf_check_common_pass;
    input [8*32-1:0] bench_label;
    input [63:0] rdcntv_cycles;
    input [63:0] tb_cycles;
    begin
        check_perf_cycles(rdcntv_cycles, tb_cycles);
        if (led !== 16'hfffd || phase !== 32'd3)
            $fatal(1, "%0s firmware failed: phase=%0d LED=%04h", bench_label, phase, led);
        wait (debug_wb_pc == END_PC);
        #2;
        if ({debug_wb_rf_we, debug_wb_rf_wnum, debug_wb_rf_wdata} !== {4'hf, 5'd4, 32'd3})
            $fatal(1, "%0s DUT reached the end PC without reporting PASS", bench_label);
    end
endtask

// Per-benchmark checker implementations
`include "perf_coremark.vh"
`include "perf_dhrystone.vh"

// Benchmark dispatchers
task open_perf_reference;
    begin
        case (perf_bench)
            32'sd0:  perf_coremark_open_trace;
            32'sd1:  perf_dhrystone_open_trace;
            default: $fatal(1, "Unsupported perf benchmark id %0d", perf_bench);
        endcase
    end
endtask

task print_perf_begin;
    begin
        case (perf_bench)
            32'sd0:  perf_coremark_print_begin;
            32'sd1:  perf_dhrystone_print_begin;
            default: $fatal(1, "Unsupported PERF_BENCH=%0d (expected 0=CoreMark, 1=Dhrystone)", perf_bench);
        endcase
    end
endtask

// Strict writeback trace comparator for perf mode
wire [31:0] write_mask = {{8{debug_wb_rf_we[3]}}, {8{debug_wb_rf_we[2]}},
                          {8{debug_wb_rf_we[1]}}, {8{debug_wb_rf_we[0]}}};
wire perf_trace_active = cfg_ready && perf_mode && resetn && open_trace && dut_trace_armed;

always @(posedge clk) begin
    #2;
    if (!resetn)
        dut_trace_armed <= 1'b0;
    else if (cfg_ready && perf_mode && open_trace == 1'b0)
        dut_trace_armed <= 1'b1;

    if (perf_trace_active && trace_ref == 0)
        open_perf_reference;

    if (perf_trace_active && |debug_wb_rf_we && debug_wb_rf_wnum != 5'd0) begin
        read_perf_reference;
        if (!trace_cmp_flag)
            $fatal(1, "Golden trace ended after row %0d, DUT writeback PC=%08h register=%0d",
                   trace_line, debug_wb_pc, debug_wb_rf_wnum);
        if (debug_wb_pc !== ref_wb_pc || debug_wb_rf_wnum !== ref_wb_rf_wnum ||
            debug_wb_rf_we !== 4'hf ||
            (debug_wb_rf_wdata & write_mask) !== (ref_wb_rf_wdata & write_mask)) begin
            $display("--------------------------------------------------------------");
            $display("[%t] Error!!! Writeback mismatch at golden trace row %0d (bench=%0d, phase=%0d)",
                     $time, trace_line, perf_bench, phase);
            $display("    reference: PC = 0x%8h, wb_rf_wnum = 0x%2h, wb_rf_wdata = 0x%8h",
                      ref_wb_pc, ref_wb_rf_wnum, ref_wb_rf_wdata & write_mask);
            $display("    mycpu    : PC = 0x%8h, wb_rf_wnum = 0x%2h, wb_rf_wdata = 0x%8h",
                      debug_wb_pc, debug_wb_rf_wnum, debug_wb_rf_wdata & write_mask);
            $display("--------------------------------------------------------------");
            #40;
            $fatal(1, "Writeback trace mismatch");
        end
        compared_rows = compared_rows + 1;
    end
end

// Confreg / timer / cycle counter snooping
always @(posedge clk) begin
    if (!resetn) begin
        tb_cycle_count <= 64'd0;
        perf_cycles_lo <= 32'd0;
        perf_cycles_hi <= 32'd0;
    end else if (perf_mode) begin
        tb_cycle_count <= tb_cycle_count + 64'd1;
    end

    if (perf_mode && resetn && |debug_wb_rf_we)
        last_writeback_pc <= debug_wb_pc;

    if (perf_mode && resetn && phase !== last_phase) begin
        last_phase <= phase;
        if (phase == 32'd1)
            $display("----[%t] Perf phase 1: performance run started", $time);
        else if (phase == 32'd2)
            $display("----[%t] Perf phase 2: validation run started", $time);
        else if (phase == 32'd3)
            $display("----[%t] Perf phase 3: firmware reported PASS, verifying result & trace...", $time);
        else if (phase == 32'd4)
            $display("----[%t] Perf phase 4: firmware reported FAIL!", $time);
        else if (phase == 32'd5)
            $display("----[%t] Perf phase 5: CPU exception!", $time);
    end

    if (perf_mode && resetn && conf_we) begin
        if (conf_addr_lo == 16'h8080)
            perf_cycles_lo <= conf_wdata;
        else if (conf_addr_lo == 16'h8090)
            perf_cycles_hi <= conf_wdata;
    end

    if (perf_mode && resetn && conf_rvalid && conf_rready && conf_addr_lo == 16'he000) begin
        if (timer_reads < 4) begin
            timer_samples[timer_reads]    <= conf_rdata;
            tb_cycle_samples[timer_reads] <= tb_cycle_count;
        end
        timer_reads <= timer_reads + 1;
    end
end

// Parse test.meta & plusargs, print startup banner, and run 40ms watchdog
initial begin : monitor_perf
    integer fd, fields, perf_timeout_ms;
    reg [127:0] kind;

    $timeformat(-9,0," ns",10);
    // Legacy functional images have no test.meta. Read the type before reset ends.
    perf_mode    = 1'b0;
    perf_bench   = 0;
    perf_display = 0;
    sim_switch   = 8'hff;
    fd = $fopen(`PERF_TEST_META_FILE, "r");
    if (fd != 0) begin
        fields = $fscanf(fd, "%s", kind);
        $fclose(fd);
        if (fields != 1 || (kind != "func" && kind != "coremark" && kind != "perf"))
            $fatal(1, "Invalid or incomplete test descriptor %s", `PERF_TEST_META_FILE);
        perf_mode = (kind == "coremark" || kind == "perf");
        if (kind == "perf") begin
            if (!$value$plusargs("PERF_BENCH=%d", perf_bench))
                perf_bench = PERF_SIM_BENCH;
            if (perf_bench < 0 || perf_bench > 127)
                $fatal(1, "Unsupported PERF_BENCH=%0d (switch[6:0] supports 0..127)", perf_bench);
            if (!$value$plusargs("PERF_DISPLAY=%d", perf_display))
                perf_display = PERF_SIM_DISPLAY;
            if (perf_display != 0 && perf_display != 1)
                $fatal(1, "Unsupported PERF_DISPLAY=%0d (expected 0=absolute, 1=per-MHz)", perf_display);
            sim_switch = {~perf_display[0], ~perf_bench[6:0]};
        end
    end
    cfg_ready = 1'b1;

    if (perf_mode) begin
        $display("");
        $display("==============================================================");
        print_perf_begin;
        $display("==============================================================");
        for (perf_timeout_ms = 0; perf_timeout_ms < 40; perf_timeout_ms = perf_timeout_ms + 1) begin
            #1_000_000;
            $display("----[%t] Perf test is running (bench=%0d, phase=%0d, compared=%0d, pc=0x%08h)",
                     $time, perf_bench, phase, compared_rows, last_writeback_pc);
        end
        $fatal(1, "Perf timeout: bench=%0d phase=%0d PC=%08h LED=%04h timer reads=%0d compared=%0d",
               perf_bench, phase, last_writeback_pc, led, timer_reads, compared_rows);
    end
end

// End-of-benchmark result verification dispatch
initial begin : check_perf_result
    reg [63:0] perf_cycles;
    reg [63:0] tb_perf_cycles;

    wait (cfg_ready);
    if (perf_mode) begin
        wait (resetn && (led == 16'hfffd || led == 16'hfffb));
        if (phase == 32'd5)
            $fatal(1, "Perf CPU exception: bench=%0d ERA=%08h ESTAT=%08h",
                   perf_bench, performance_ticks, iterations);

        perf_cycles    = {perf_cycles_hi, perf_cycles_lo};
        tb_perf_cycles = tb_cycle_samples[1] - tb_cycle_samples[0];

        case (perf_bench)
            32'sd0:  perf_coremark_verify(perf_cycles, tb_perf_cycles);
            32'sd1:  perf_dhrystone_verify(perf_cycles, tb_perf_cycles);
            default: $fatal(1, "Unsupported perf benchmark id %0d", perf_bench);
        endcase
        $finish;
    end
end

endmodule
