// 五级流水线核心，组织各阶段、CSR/TLB 和类 SRAM 接口之间的连接。
// IF/ID、ID/EX、EX/MEM、MEM/WB 寄存器分别封装在 IF、ID、EX、MEM 内。
// ID 的分支结果反馈给 IF；WB 的写端口反馈给 ID 内部的寄存器堆。
`include "csr_defs.vh"

module mycpu_core (
    // 时钟与低有效复位
    input  wire         clk,
    input  wire         resetn,
    // 八路高电平有效硬件中断；无外部中断源的 SoC 应连接 8'b0。
    input  wire [7:0]   hw_int_in,

    // 类 SRAM 指令接口：req && addr_ok 接受请求，data_ok 标识该请求完成。
    // size：00/01/10 分别为字节/半字/字；wstrb 每位控制一个字节。
    output wire         inst_sram_req,
    output wire         inst_sram_wr,
    output wire [1:0]   inst_sram_size,
    output wire [3:0]   inst_sram_wstrb,
    input  wire         inst_sram_addr_ok,
    input  wire         inst_sram_data_ok,
    output wire [31:0]  inst_sram_addr,
    output wire [11:0]  inst_page_offset,
    output wire         inst_uncached,
    output wire [31:0]  inst_sram_wdata,
    input  wire [31:0]  inst_sram_rdata,

    // 类 SRAM 数据接口：EX 发请求，MEM 等待 load/store 的完成响应。
    // 数据端一次只挂起一笔事务，store 也必须收到 data_ok 才离开 MEM。
    output wire         data_sram_req,
    output wire         data_sram_wr,
    output wire         data_uncached,
    output wire [1:0]   data_sram_size,
    output wire [3:0]   data_sram_wstrb,
    input  wire         data_sram_addr_ok,
    input  wire         data_sram_data_ok,
    output wire [31:0]  data_sram_addr,
    output wire [31:0]  data_sram_wdata,
    input  wire [31:0]  data_sram_rdata,

    // 写回调试接口
    output wire [31:0]  debug_wb_pc,
    output wire [3:0]   debug_wb_rf_we,
    output wire [4:0]   debug_wb_rf_wnum,
    output wire [31:0]  debug_wb_rf_wdata
);

// ID → IF：分支反馈和前端冻结控制。
// EX 的多周期访存、除法和下游反压通过 allow_in 传回 ID/IF。
// ready_go 仅用于各模块内部；顶层传递接收能力与有效位。
wire         id_allow_in;
wire         mem_allow_in;
wire         mem_req_block;
wire         br_stall;
wire         ex_allow_in;
wire         ex_pending_we;
wire [4:0]   ex_pending_dest;
wire         ex_forward_we;
wire [4:0]   ex_forward_dest;
wire [31:0]  ex_forward_data;
wire         mem_pending_we;
wire [4:0]   mem_pending_dest;
wire         mem_forward_we;
wire [4:0]   mem_forward_dest;
wire [31:0]  mem_forward_data;
wire         br_taken;
wire [31:0]  br_target;

// IF → ID：指令有效位、PC 和指令字
wire         if_id_valid;
wire [31:0]  if_id_pc,
             if_id_inst;

// ID → EX：操作数、立即数和后续阶段控制
wire         id_ex_valid;
wire [31:0]  id_ex_pc,
             id_ex_rj_value,
             id_ex_rkd_value,
             id_ex_imm;
// [11:0] 为原有 ALU 控制，[18:12] 为 mul/div 控制。
wire [18:0]  id_ex_alu_op;
wire         id_ex_src1_is_pc,
             id_ex_src2_is_imm,
             id_ex_res_from_mem,
             id_ex_mem_we,
             id_ex_load_unsigned,
             id_ex_gr_we;
wire [1:0]   id_ex_mem_size;
wire [4:0]   id_ex_dest;

// EX → MEM：运算结果、存储数据和后续阶段控制
wire         ex_mem_valid;
wire [31:0]  ex_mem_pc,
             ex_mem_alu_result,
             ex_mem_store_data;
wire         ex_mem_res_from_mem,
             ex_mem_mem_we,
             ex_mem_load_unsigned,
             ex_mem_gr_we;
wire [1:0]   ex_mem_mem_size;
wire [4:0]   ex_mem_dest;

// MEM → WB：写回数据和控制
wire         mem_wb_valid;
wire [31:0]  mem_wb_pc,
             mem_wb_alu_result,
             mem_wb_mem_result;
wire         mem_wb_res_from_mem,
             mem_wb_load_unsigned,
             mem_wb_gr_we;
wire [1:0]   mem_wb_mem_size,
             mem_wb_addr_low;
wire [4:0]   mem_wb_dest;

// WB → ID：寄存器堆写回
wire         rf_we;
wire [4:0]   rf_waddr;
wire [31:0]  rf_wdata;

// CSR/TLB 操作与异常随指令传到 WB 统一提交，总线布局见 csr_defs.vh。
wire [`CSR_BUS_WD-1:0] id_ex_csr_bus, ex_mem_csr_bus, mem_wb_csr_bus;
wire [`EX_BUS_WD-1:0] id_ex_ex_bus, ex_mem_ex_bus, mem_wb_ex_bus;
wire         has_int;
// CSR 写和 TLB 指令串行提交，年轻指令等到新映射及权限生效后再进入 EX。
wire         csr_pending = (id_ex_valid && (id_ex_csr_bus[`CSR_BUS_WE] ||
                                             (|id_ex_csr_bus[`CSR_BUS_SRCH:`CSR_BUS_INV]))) ||
                           (ex_mem_valid && (ex_mem_csr_bus[`CSR_BUS_WE] ||
                                              (|ex_mem_csr_bus[`CSR_BUS_SRCH:`CSR_BUS_INV]))) ||
                           (mem_wb_valid && (mem_wb_csr_bus[`CSR_BUS_WE] ||
                                              (|mem_wb_csr_bus[`CSR_BUS_SRCH:`CSR_BUS_INV])));
// IF、EX 提供 VA，CSR 内的翻译逻辑返回 PA 和异常码，AXI 桥接收的是 PA。
wire [1:0]   current_plv;
wire [31:0]  fetch_va, fetch_pa, data_va, data_pa;
wire [1:0]   fetch_mat, data_mat;
wire [5:0]   fetch_ecode, if_id_fetch_ecode, data_ecode;
wire         data_store;
// 4 KiB 页内的组索引和行内偏移在翻译前后相同，和物理 Tag 并行送给 ICache。
assign inst_page_offset = fetch_va[11:0];
assign inst_uncached = fetch_mat != 2'b01;
wire         flush;
wire [31:0]  flush_pc;

// IF：PC、取指和 IF/ID 寄存器
if_stage u_if (
    .fetch_va            (fetch_va),
    .fetch_pa            (fetch_pa),
    .fetch_ecode         (fetch_ecode),
    .if_id_fetch_ecode   (if_id_fetch_ecode),
    // WB 的异常、返回和重取指优先于 ID 的分支重定向。
    .id_allow_in         (id_allow_in),
    .br_stall            (br_stall),
    .clk                 (clk),
    .resetn              (resetn),
    .redirect_i          (flush || br_taken),
    .redirect_pc_i       (flush ? flush_pc : br_target),
    .inst_sram_rdata     (inst_sram_rdata),
    .inst_sram_req       (inst_sram_req),
    .inst_sram_wr        (inst_sram_wr),
    .inst_sram_size      (inst_sram_size),
    .inst_sram_wstrb     (inst_sram_wstrb),
    .inst_sram_addr_ok   (inst_sram_addr_ok),
    .inst_sram_data_ok   (inst_sram_data_ok),
    .inst_sram_addr      (inst_sram_addr),
    .inst_sram_wdata     (inst_sram_wdata),
    .if_id_valid         (if_id_valid),
    .if_id_pc            (if_id_pc),
    .if_id_inst          (if_id_inst)
);

// ID：译码、寄存器堆、分支判断和 ID/EX 寄存器
id_stage u_id (
    .current_plv         (current_plv),
    .if_id_fetch_ecode   (if_id_fetch_ecode),
    .has_int             (has_int),
    .csr_pending         (csr_pending),
    .id_ex_ex_bus        (id_ex_ex_bus),
    .flush               (flush),
    .id_ex_csr_bus       (id_ex_csr_bus),
    .ex_pending_we       (ex_pending_we),
    .ex_pending_dest     (ex_pending_dest),
    .mem_pending_we      (mem_pending_we),
    .mem_pending_dest    (mem_pending_dest),
    .ex_forward_we       (ex_forward_we),
    .ex_forward_dest     (ex_forward_dest),
    .ex_forward_data     (ex_forward_data),
    .mem_forward_we      (mem_forward_we),
    .mem_forward_dest    (mem_forward_dest),
    .mem_forward_data    (mem_forward_data),
    .ex_allow_in         (ex_allow_in),
    .id_allow_in         (id_allow_in),
    .br_stall            (br_stall),
    .clk                 (clk),
    .resetn              (resetn),
    .if_id_valid         (if_id_valid),
    .if_id_pc            (if_id_pc),
    .if_id_inst          (if_id_inst),
    .rf_we               (rf_we),
    .rf_waddr            (rf_waddr),
    .rf_wdata            (rf_wdata),
    .br_taken            (br_taken),
    .br_target           (br_target),
    .id_ex_valid         (id_ex_valid),
    .id_ex_pc            (id_ex_pc),
    .id_ex_rj_value      (id_ex_rj_value),
    .id_ex_rkd_value     (id_ex_rkd_value),
    .id_ex_imm           (id_ex_imm),
    .id_ex_alu_op        (id_ex_alu_op),
    .id_ex_src1_is_pc    (id_ex_src1_is_pc),
    .id_ex_src2_is_imm   (id_ex_src2_is_imm),
    .id_ex_res_from_mem  (id_ex_res_from_mem),
    .id_ex_mem_we        (id_ex_mem_we),
    .id_ex_mem_size      (id_ex_mem_size),
    .id_ex_load_unsigned (id_ex_load_unsigned),
    .id_ex_gr_we         (id_ex_gr_we),
    .id_ex_dest          (id_ex_dest)
);

// EX：ALU、数据地址请求和 EX/MEM 寄存器
ex_stage u_ex (
    .data_va             (data_va),
    .data_store          (data_store),
    .data_pa             (data_pa),
    .data_mat            (data_mat),
    .data_ecode          (data_ecode),
    .mem_allow_in        (mem_allow_in),
    .mem_req_block       (mem_req_block),
    .data_sram_req       (data_sram_req),
    .data_sram_wr        (data_sram_wr),
    .data_uncached       (data_uncached),
    .data_sram_size      (data_sram_size),
    .data_sram_wstrb     (data_sram_wstrb),
    .data_sram_addr      (data_sram_addr),
    .data_sram_wdata     (data_sram_wdata),
    .data_sram_addr_ok   (data_sram_addr_ok),
    .id_ex_ex_bus        (id_ex_ex_bus),
    .ex_mem_ex_bus       (ex_mem_ex_bus),
    .flush               (flush),
    .id_ex_csr_bus       (id_ex_csr_bus),
    .ex_mem_csr_bus      (ex_mem_csr_bus),
    .allow_in            (ex_allow_in),
    .ex_pending_we       (ex_pending_we),
    .ex_pending_dest     (ex_pending_dest),
    .ex_forward_we       (ex_forward_we),
    .ex_forward_dest     (ex_forward_dest),
    .ex_forward_data     (ex_forward_data),
    .clk                 (clk),
    .resetn              (resetn),
    .id_ex_valid         (id_ex_valid),
    .id_ex_pc            (id_ex_pc),
    .id_ex_rj_value      (id_ex_rj_value),
    .id_ex_rkd_value     (id_ex_rkd_value),
    .id_ex_imm           (id_ex_imm),
    .id_ex_alu_op        (id_ex_alu_op),
    .id_ex_src1_is_pc    (id_ex_src1_is_pc),
    .id_ex_src2_is_imm   (id_ex_src2_is_imm),
    .id_ex_res_from_mem  (id_ex_res_from_mem),
    .id_ex_mem_we        (id_ex_mem_we),
    .id_ex_mem_size      (id_ex_mem_size),
    .id_ex_load_unsigned (id_ex_load_unsigned),
    .id_ex_gr_we         (id_ex_gr_we),
    .id_ex_dest          (id_ex_dest),
    .ex_mem_valid        (ex_mem_valid),
    .ex_mem_pc           (ex_mem_pc),
    .ex_mem_alu_result   (ex_mem_alu_result),
    .ex_mem_store_data   (ex_mem_store_data),
    .ex_mem_res_from_mem (ex_mem_res_from_mem),
    .ex_mem_mem_we       (ex_mem_mem_we),
    .ex_mem_mem_size     (ex_mem_mem_size),
    .ex_mem_load_unsigned(ex_mem_load_unsigned),
    .ex_mem_gr_we        (ex_mem_gr_we),
    .ex_mem_dest         (ex_mem_dest)
);

// MEM：数据响应接收和 MEM/WB 寄存器
mem_stage u_mem (
    .allow_in            (mem_allow_in),
    .mem_req_block       (mem_req_block),
    .data_sram_data_ok   (data_sram_data_ok),
    .ex_mem_ex_bus       (ex_mem_ex_bus),
    .mem_wb_ex_bus       (mem_wb_ex_bus),
    .flush               (flush),
    .ex_mem_csr_bus      (ex_mem_csr_bus),
    .mem_wb_csr_bus      (mem_wb_csr_bus),
    .mem_pending_we      (mem_pending_we),
    .mem_pending_dest    (mem_pending_dest),
    .mem_forward_we      (mem_forward_we),
    .mem_forward_dest    (mem_forward_dest),
    .mem_forward_data    (mem_forward_data),
    .clk                 (clk),
    .resetn              (resetn),
    .ex_mem_valid        (ex_mem_valid),
    .ex_mem_pc           (ex_mem_pc),
    .ex_mem_alu_result   (ex_mem_alu_result),
    .ex_mem_store_data   (ex_mem_store_data),
    .ex_mem_res_from_mem (ex_mem_res_from_mem),
    .ex_mem_mem_we       (ex_mem_mem_we),
    .ex_mem_mem_size     (ex_mem_mem_size),
    .ex_mem_load_unsigned(ex_mem_load_unsigned),
    .ex_mem_gr_we        (ex_mem_gr_we),
    .ex_mem_dest         (ex_mem_dest),
    .data_sram_rdata     (data_sram_rdata),
    .mem_wb_valid        (mem_wb_valid),
    .mem_wb_pc           (mem_wb_pc),
    .mem_wb_alu_result   (mem_wb_alu_result),
    .mem_wb_mem_result   (mem_wb_mem_result),
    .mem_wb_res_from_mem (mem_wb_res_from_mem),
    .mem_wb_mem_size     (mem_wb_mem_size),
    .mem_wb_load_unsigned(mem_wb_load_unsigned),
    .mem_wb_addr_low     (mem_wb_addr_low),
    .mem_wb_gr_we        (mem_wb_gr_we),
    .mem_wb_dest         (mem_wb_dest)
);

// WB：写回选择与调试输出
wb_stage u_wb (
    .current_plv         (current_plv),
    .fetch_va            (fetch_va),
    .fetch_pa            (fetch_pa),
    .fetch_mat           (fetch_mat),
    .fetch_ecode         (fetch_ecode),
    .data_va             (data_va),
    .data_store          (data_store),
    .data_pa             (data_pa),
    .data_mat            (data_mat),
    .data_ecode          (data_ecode),
    .hw_int_in           (hw_int_in),
    .has_int             (has_int),
    .mem_wb_ex_bus       (mem_wb_ex_bus),
    .clk                 (clk),
    .mem_wb_csr_bus      (mem_wb_csr_bus),
    .flush               (flush),
    .flush_pc            (flush_pc),
    .resetn              (resetn),
    .mem_wb_valid        (mem_wb_valid),
    .mem_wb_pc           (mem_wb_pc),
    .mem_wb_alu_result   (mem_wb_alu_result),
    .mem_wb_mem_result   (mem_wb_mem_result),
    .mem_wb_res_from_mem (mem_wb_res_from_mem),
    .mem_wb_mem_size     (mem_wb_mem_size),
    .mem_wb_load_unsigned(mem_wb_load_unsigned),
    .mem_wb_addr_low     (mem_wb_addr_low),
    .mem_wb_gr_we        (mem_wb_gr_we),
    .mem_wb_dest         (mem_wb_dest),
    .rf_we               (rf_we),
    .rf_waddr            (rf_waddr),
    .rf_wdata            (rf_wdata),
    .debug_wb_pc         (debug_wb_pc),
    .debug_wb_rf_we      (debug_wb_rf_we),
    .debug_wb_rf_wnum    (debug_wb_rf_wnum),
    .debug_wb_rf_wdata   (debug_wb_rf_wdata)
);

endmodule
