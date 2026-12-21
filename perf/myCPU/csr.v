`include "csr_defs.vh"

// 控制状态寄存器集中管理；指令访问和异常硬件更新均在 WB 提交。
// 保留位读零且不可写，未实现地址读零、忽略写入。
module csr (
    input  wire        clk,
    input  wire        resetn,
    input  wire [7:0]  hw_int_in,
    output wire        has_int,
    output reg  [63:0] stable_counter,
    input  wire [13:0] csr_num,
    output reg  [31:0] csr_rdata,
    input  wire        csr_we,
    input  wire [31:0] csr_wmask,
    input  wire [31:0] csr_wdata,
    input  wire        wb_ex,
    input  wire [31:0] wb_pc,
    input  wire [5:0]  wb_ecode,
    input  wire [8:0]  wb_esubcode,
    input  wire [31:0] wb_badv,
    input  wire        ertn_flush,
    output wire [31:0] ex_entry,
    output wire [31:0] ex_era,
    // WB 已检查指令有效性和异常。tlb_op 的每一位对应一种提交操作。
    input  wire [4:0]  tlb_op,
    input  wire [4:0]  inv_op,
    input  wire [9:0]  inv_asid,
    input  wire [18:0] inv_vppn,
    // IF 和 EX 的组合翻译端口，分别返回物理地址和异常码。
    output wire [1:0]  current_plv,
    input  wire [31:0] fetch_va,
    output wire [31:0] fetch_pa,
    output wire [1:0]  fetch_mat,
    output wire [5:0]  fetch_ecode,
    input  wire [31:0] data_va,
    input  wire        data_store,
    output wire [31:0] data_pa,
    output wire [1:0]  data_mat,
    output wire [5:0]  data_ecode
);

reg [1:0] crmd_plv;
reg       crmd_ie;
reg       crmd_da, crmd_pg;
reg [1:0] crmd_datf, crmd_datm;
reg [1:0] prmd_pplv;
reg       prmd_pie;
reg [1:0] estat_sw;
reg [5:0] estat_ecode;
reg [8:0] estat_esubcode;
reg [31:0] era;
reg [25:0] eentry_va;
reg [31:0] save0, save1, save2, save3;

// TLBIDX 保存表项索引、页大小和不存在标志 NE。
// TLBEHI 保存虚双页号，TLBELO0/1 保存偶页和奇页的映射及属性。
reg [25:0] tlbrentry_pa;
reg [3:0]  tlbidx_index;
reg [5:0]  tlbidx_ps;
reg        tlbidx_ne;
reg [18:0] tlbehi_vppn;
reg [27:0] tlbelo0, tlbelo1;
reg [9:0]  asid;
reg [31:0] dmw0, dmw1;
reg [4:0]  fill_lfsr;

wire [31:0] masked_value = (csr_wmask & csr_wdata) |
                           (~csr_wmask & csr_rdata);
wire refill_ex = wb_ecode == `ECODE_TLBR;
wire tlb_ex = refill_ex || wb_ecode == `ECODE_PIL ||
              wb_ecode == `ECODE_PIS || wb_ecode == `ECODE_PIF ||
              wb_ecode == `ECODE_PME || wb_ecode == `ECODE_PPI;
// CRMD.DA=1、PG=0 为直接地址模式。DA=0、PG=1 时启用 DMW/TLB。
wire paging = !crmd_da && crmd_pg;
assign ex_entry = refill_ex ? {tlbrentry_pa, 6'b0} : {eentry_va, 6'b0};
assign ex_era = era;
assign current_plv = crmd_plv;

wire tlbsrch, tlbrd, tlbwr, tlbfill, invtlb;
assign {tlbsrch, tlbrd, tlbwr, tlbfill, invtlb} = tlb_op;
wire        s0_found, s1_found;
wire [3:0]  s1_index;
wire [1:0]  s0_mat, s1_mat;
wire [19:0] s0_ppn, s1_ppn;
wire [5:0]  s0_ps, s1_ps;
wire [1:0]  s0_plv, s1_plv;
wire        s0_v, s1_d, s1_v;

wire        r_e, r_g;
wire [18:0] r_vppn;
wire [5:0]  r_ps;
wire [9:0]  r_asid;
wire [19:0] r_ppn0, r_ppn1;
wire [1:0]  r_plv0, r_plv1, r_mat0, r_mat1;
wire        r_d0, r_d1, r_v0, r_v1;

// 数据访存使用 EX 保存的 VA。TLBSRCH 用 TLBEHI/ASID 查表，
// INVTLB 用指令给出的 VA/ASID 清表。两条指令串行到 WB，
// 此时年轻访存仍在 ID 等待，可以安全占用查找端口 1。
wire [18:0] s1_vppn = invtlb  ? inv_vppn :
                      tlbsrch ? tlbehi_vppn : data_va[31:13];
wire        s1_va_bit12 = !(invtlb || tlbsrch) && data_va[12];
wire [9:0]  s1_asid = invtlb ? inv_asid : asid;

// CSR 按软件可见的位布局保存 TLBELO，在接口处拆分和拼接字段。
wire [27:0] r_tlbelo0 = {r_ppn0, 1'b0, r_g, r_mat0, r_plv0, r_d0, r_v0};
wire [27:0] r_tlbelo1 = {r_ppn1, 1'b0, r_g, r_mat1, r_plv1, r_d1, r_v1};

tlb u_tlb (
    .clk           (clk),
    .resetn        (resetn),

    .s0_vppn       (fetch_va[31:13]),
    .s0_va_bit12   (fetch_va[12]),
    .s0_asid       (asid),
    .s0_found      (s0_found),
    .s0_index      (),
    .s0_ppn        (s0_ppn),
    .s0_ps         (s0_ps),
    .s0_plv        (s0_plv),
    .s0_mat        (s0_mat),
    .s0_d          (),
    .s0_v          (s0_v),

    .s1_vppn       (s1_vppn),
    .s1_va_bit12   (s1_va_bit12),
    .s1_asid       (s1_asid),
    .s1_found      (s1_found),
    .s1_index      (s1_index),
    .s1_ppn        (s1_ppn),
    .s1_ps         (s1_ps),
    .s1_plv        (s1_plv),
    .s1_mat        (s1_mat),
    .s1_d          (s1_d),
    .s1_v          (s1_v),

    .invtlb_valid  (invtlb),
    .invtlb_op     (inv_op),

    .we            (tlbwr || tlbfill),
    .w_index       (tlbfill ? fill_lfsr[3:0] : tlbidx_index),
    // 重填异常处理期间强制写入有效表项，平时由 TLBIDX.NE 决定。
    .w_e           (estat_ecode == `ECODE_TLBR || !tlbidx_ne),
    .w_vppn        (tlbehi_vppn),
    .w_ps          (tlbidx_ps),
    .w_asid        (asid),
    .w_g           (tlbelo0[6] && tlbelo1[6]),
    .w_ppn0        (tlbelo0[27:8]),
    .w_plv0        (tlbelo0[3:2]),
    .w_mat0        (tlbelo0[5:4]),
    .w_d0          (tlbelo0[1]),
    .w_v0          (tlbelo0[0]),
    .w_ppn1        (tlbelo1[27:8]),
    .w_plv1        (tlbelo1[3:2]),
    .w_mat1        (tlbelo1[5:4]),
    .w_d1          (tlbelo1[1]),
    .w_v1          (tlbelo1[0]),

    .r_index       (tlbidx_index),
    .r_e           (r_e),
    .r_vppn        (r_vppn),
    .r_ps          (r_ps),
    .r_asid        (r_asid),
    .r_g           (r_g),
    .r_ppn0        (r_ppn0),
    .r_plv0        (r_plv0),
    .r_mat0        (r_mat0),
    .r_d0          (r_d0),
    .r_v0          (r_v0),
    .r_ppn1        (r_ppn1),
    .r_plv1        (r_plv1),
    .r_mat1        (r_mat1),
    .r_d1          (r_d1),
    .r_v1          (r_v1)
);

addr_translate #(.FETCH(1)) u_fetch_translate (
    .va(fetch_va), .is_store(1'b0), .paging(paging), .plv(crmd_plv),
    .direct_mat(crmd_datf), .tlb_mat(s0_mat),
    .dmw0(dmw0), .dmw1(dmw1), .tlb_found(s0_found), .tlb_ps(s0_ps),
    .tlb_ppn(s0_ppn), .tlb_plv(s0_plv), .tlb_d(1'b0), .tlb_v(s0_v),
    .pa(fetch_pa), .mat(fetch_mat), .ecode(fetch_ecode)
);

addr_translate u_data_translate (
    .va(data_va), .is_store(data_store), .paging(paging), .plv(crmd_plv),
    .direct_mat(crmd_datm), .tlb_mat(s1_mat),
    .dmw0(dmw0), .dmw1(dmw1), .tlb_found(s1_found), .tlb_ps(s1_ps),
    .tlb_ppn(s1_ppn), .tlb_plv(s1_plv), .tlb_d(s1_d), .tlb_v(s1_v),
    .pa(data_pa), .mat(data_mat), .ecode(data_ecode)
);

reg [12:0] ecfg_lie;
reg [7:0]  estat_hw;
reg        estat_timer;
reg [31:0] badv;
reg [31:0] tid;
reg        tcfg_en;
reg        tcfg_periodic;
reg [29:0] tcfg_initval;
reg [31:0] timer_value;

wire [12:0] interrupt_status = {1'b0, estat_timer, 1'b0, estat_hw, estat_sw};
wire [31:0] tcfg_value = {tcfg_initval, tcfg_periodic, tcfg_en};
wire        write_tcfg = csr_we && csr_num == `CSR_TCFG;
assign has_int = crmd_ie && (|(ecfg_lie & interrupt_status));

always @(*) begin
    case (csr_num)
        `CSR_CRMD:   csr_rdata = {23'b0, crmd_datm, crmd_datf, crmd_pg,
                                crmd_da, crmd_ie, crmd_plv};
        `CSR_PRMD:   csr_rdata = {29'b0, prmd_pie, prmd_pplv};
        `CSR_ESTAT:  csr_rdata = {1'b0, estat_esubcode, estat_ecode,
                                3'b0, interrupt_status};
        `CSR_ERA:    csr_rdata = era;
        `CSR_EENTRY: csr_rdata = {eentry_va, 6'b0};
        `CSR_TLBIDX: csr_rdata = {tlbidx_ne, 1'b0, tlbidx_ps, 20'b0, tlbidx_index};
        `CSR_TLBEHI: csr_rdata = {tlbehi_vppn, 13'b0};
        `CSR_TLBELO0: csr_rdata = {4'b0, tlbelo0};
        `CSR_TLBELO1: csr_rdata = {4'b0, tlbelo1};
        `CSR_ASID:   csr_rdata = {8'b0, 8'd10, 6'b0, asid};
        `CSR_TLBRENTRY: csr_rdata = {tlbrentry_pa, 6'b0};
        `CSR_DMW0:   csr_rdata = dmw0;
        `CSR_DMW1:   csr_rdata = dmw1;
        `CSR_SAVE0:  csr_rdata = save0;
        `CSR_SAVE1:  csr_rdata = save1;
        `CSR_SAVE2:  csr_rdata = save2;
        `CSR_SAVE3:  csr_rdata = save3;
        `CSR_ECFG:   csr_rdata = {19'b0, ecfg_lie};
        `CSR_BADV:   csr_rdata = badv;
        `CSR_TID:    csr_rdata = tid;
        `CSR_TCFG:   csr_rdata = tcfg_value;
        `CSR_TVAL:   csr_rdata = timer_value;
        `CSR_TICLR:  csr_rdata = 32'b0;
        default:     csr_rdata = 32'b0;
    endcase
end

// CRMD：异常入口保存前状态并关闭中断，ertn 恢复 PLV/IE。
always @(posedge clk) begin
    if (!resetn) begin
        crmd_plv <= 2'b0;
        crmd_ie <= 1'b0;
        crmd_da <= 1'b1;
        crmd_pg <= 1'b0;
        crmd_datf <= 2'b0;
        crmd_datm <= 2'b0;
    end else if (wb_ex) begin
        crmd_plv <= 2'b0;
        crmd_ie <= 1'b0;
        // 重填入口使用物理地址，可在缺少 TLB 映射时执行处理程序。
        if (refill_ex) begin
            crmd_da <= 1'b1;
            crmd_pg <= 1'b0;
        end
    end else if (ertn_flush) begin
        crmd_plv <= prmd_pplv;
        crmd_ie <= prmd_pie;
        // 从重填异常返回时恢复分页，ERA 仍按虚地址执行翻译。
        if (estat_ecode == `ECODE_TLBR) begin
            crmd_da <= 1'b0;
            crmd_pg <= 1'b1;
        end
    end else if (csr_we && csr_num == `CSR_CRMD) begin
        crmd_plv <= masked_value[1:0];
        crmd_ie <= masked_value[2];
        crmd_da <= masked_value[3];
        crmd_pg <= masked_value[4];
        crmd_datf <= masked_value[6:5];
        crmd_datm <= masked_value[8:7];
    end
end

// TLB 管理和软件 CSR 写都在 WB 的上升沿提交，异常更新拥有优先级。
always @(posedge clk) begin
    if (!resetn) begin
        tlbidx_index <= 4'b0;
        tlbidx_ps <= 6'b0;
        tlbidx_ne <= 1'b1;
        tlbehi_vppn <= 19'b0;
        tlbelo0 <= 28'b0;
        tlbelo1 <= 28'b0;
        asid <= 10'b0;
        tlbrentry_pa <= 26'b0;
        dmw0 <= 32'b0;
        dmw1 <= 32'b0;
    end else if (wb_ex && tlb_ex) begin
        // 记录故障虚双页号，软件可据此查页表或执行 TLBSRCH。
        tlbehi_vppn <= wb_badv[31:13];
    end else if (tlbsrch) begin
        // 查找失败时只置 NE，保留原 INDEX。
        tlbidx_ne <= !s1_found;
        if (s1_found)
            tlbidx_index <= s1_index;
    end else if (tlbrd) begin
        // 读取不存在的项保留 INDEX，其余映射字段按规范清零。
        tlbidx_ne <= !r_e;
        tlbidx_ps <= r_e ? r_ps : 6'b0;
        tlbehi_vppn <= r_e ? r_vppn : 19'b0;
        tlbelo0 <= r_e ? r_tlbelo0 : 28'b0;
        tlbelo1 <= r_e ? r_tlbelo1 : 28'b0;
        asid <= r_e ? r_asid : 10'b0;
    end else if (csr_we) begin
        case (csr_num)
            `CSR_TLBIDX: begin
                tlbidx_index <= masked_value[3:0];
                tlbidx_ps <= masked_value[29:24];
                tlbidx_ne <= masked_value[31];
            end
            `CSR_TLBEHI: tlbehi_vppn <= masked_value[31:13];
            `CSR_TLBELO0: tlbelo0 <= masked_value[27:0] & 28'hfffff7f;
            `CSR_TLBELO1: tlbelo1 <= masked_value[27:0] & 28'hfffff7f;
            `CSR_ASID: asid <= masked_value[9:0];
            `CSR_TLBRENTRY: tlbrentry_pa <= masked_value[31:6];
            `CSR_DMW0: dmw0 <= masked_value & 32'hee000039;
            `CSR_DMW1: dmw1 <= masked_value & 32'hee000039;
            default: begin end
        endcase
    end
end

// TLBFILL 采样自由运行的 5 位 LFSR，低四位可以选到全部 16 个表项。
always @(posedge clk) begin
    if (!resetn)
        fill_lfsr <= 5'd1;
    else
        fill_lfsr <= {fill_lfsr[3:0], fill_lfsr[4] ^ fill_lfsr[2]};
end

// 稳定计数器不受流水线停顿影响，每个时钟周期递增一次。
always @(posedge clk) begin
    if (!resetn)
        stable_counter <= 64'b0;
    else
        stable_counter <= stable_counter + 64'd1;
end

always @(posedge clk) begin
    if (!resetn) begin
        prmd_pplv <= 2'b0;
        prmd_pie <= 1'b0;
    end else if (wb_ex) begin
        prmd_pplv <= crmd_plv;
        prmd_pie <= crmd_ie;
    end else if (csr_we && csr_num == `CSR_PRMD) begin
        prmd_pplv <= masked_value[1:0];
        prmd_pie <= masked_value[2];
    end
end

// 软件中断位可写；异常编码由硬件更新，CSR 写不能修改。
always @(posedge clk) begin
    if (!resetn)
        estat_sw <= 2'b0;
    else if (csr_we && csr_num == `CSR_ESTAT)
        estat_sw <= masked_value[1:0];
end

always @(posedge clk) begin
    if (!resetn)
        era <= 32'b0;
    else if (wb_ex)
        // 保存异常指令自身 PC；是否跳过该指令由处理程序决定。
        era <= wb_pc;
    else if (csr_we && csr_num == `CSR_ERA)
        era <= masked_value;
end

always @(posedge clk) begin
    if (!resetn)
        eentry_va <= 26'b0;
    else if (csr_we && csr_num == `CSR_EENTRY)
        eentry_va <= masked_value[31:6];
end

always @(posedge clk) begin
    if (!resetn) begin
        save0 <= 32'b0;
        save1 <= 32'b0;
        save2 <= 32'b0;
        save3 <= 32'b0;
    end else if (csr_we) begin
        case (csr_num)
            `CSR_SAVE0: save0 <= masked_value;
            `CSR_SAVE1: save1 <= masked_value;
            `CSR_SAVE2: save2 <= masked_value;
            `CSR_SAVE3: save3 <= masked_value;
            default: begin end
        endcase
    end
end

always @(posedge clk) begin
    if (!resetn) begin
        estat_ecode <= 6'b0;
        estat_esubcode <= 9'b0;
    end else if (wb_ex) begin
        estat_ecode <= wb_ecode;
        estat_esubcode <= wb_esubcode;
    end
end

// BADV 的硬件更新优先于软件写；非地址异常保持原值。
always @(posedge clk) begin
    if (!resetn)
        badv <= 32'b0;
    else if (wb_ex && ((wb_ecode == `ECODE_ADE && wb_esubcode == `ESUBCODE_ADEF) ||
                       wb_ecode == `ECODE_ALE || tlb_ex))
        badv <= wb_badv;
    else if (csr_we && csr_num == `CSR_BADV)
        badv <= masked_value;
end

always @(posedge clk) begin
    if (!resetn) begin
        ecfg_lie <= 13'b0;
        tid <= 32'b0;
        estat_hw <= 8'b0;
    end else begin
        // 硬件中断在 CPU 时钟域采样；未实现的 IS[10]/IS[12] 恒零。
        estat_hw <= hw_int_in;
        if (csr_we && csr_num == `CSR_ECFG)
            ecfg_lie <= masked_value[12:0] & 13'h1bff;
        if (csr_we && csr_num == `CSR_TID)
            tid <= masked_value;
    end
end

// 配置字段与倒计数器分开维护。单次到期不清 En，TVAL 全 1 表示停止。
always @(posedge clk) begin
    if (!resetn) begin
        tcfg_en <= 1'b0;
        tcfg_periodic <= 1'b0;
        tcfg_initval <= 30'b0;
    end else if (write_tcfg) begin
        tcfg_en <= masked_value[0];
        tcfg_periodic <= masked_value[1];
        tcfg_initval <= masked_value[31:2];
    end
end

always @(posedge clk) begin
    if (!resetn)
        timer_value <= 32'hffff_ffff;
    else if (write_tcfg && masked_value[0])
        timer_value <= {masked_value[31:2], 2'b0};
    else if (tcfg_en && timer_value != 32'hffff_ffff) begin
        if (timer_value == 32'b0 && tcfg_periodic)
            timer_value <= {tcfg_initval, 2'b0};
        else
            timer_value <= timer_value - 32'd1;
    end
end

// 到期与 TICLR 写一清除同拍时到期优先；关闭定时器不清中断状态。
always @(posedge clk) begin
    if (!resetn)
        estat_timer <= 1'b0;
    else if (tcfg_en && timer_value == 32'b0)
        estat_timer <= 1'b1;
    else if (csr_we && csr_num == `CSR_TICLR && csr_wmask[0] && csr_wdata[0])
        estat_timer <= 1'b0;
end

endmodule
