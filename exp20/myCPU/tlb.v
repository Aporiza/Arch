// 教材 §9.2 的双查找端口 TLB。每个表项包含公共字段及一对奇偶页。
module tlb #(
    parameter TLBNUM = 16
) (
    input  wire                       clk,

    // 查找端口 0：pre-IF 取指。
    input  wire [18:0]                s0_vppn,
    input  wire                       s0_va_bit12,
    input  wire [9:0]                 s0_asid,
    output wire                       s0_found,
    output wire [$clog2(TLBNUM)-1:0]  s0_index,
    output wire [19:0]                s0_ppn,
    output wire [5:0]                 s0_ps,
    output wire [1:0]                 s0_plv,
    output wire [1:0]                 s0_mat,
    output wire                       s0_d,
    output wire                       s0_v,

    // 查找端口 1：数据访存、TLBSRCH 和 INVTLB。
    input  wire [18:0]                s1_vppn,
    input  wire                       s1_va_bit12,
    input  wire [9:0]                 s1_asid,
    output wire                       s1_found,
    output wire [$clog2(TLBNUM)-1:0]  s1_index,
    output wire [19:0]                s1_ppn,
    output wire [5:0]                 s1_ps,
    output wire [1:0]                 s1_plv,
    output wire [1:0]                 s1_mat,
    output wire                       s1_d,
    output wire                       s1_v,

    input  wire                       invtlb_valid,
    input  wire [4:0]                 invtlb_op,

    // TLBWR / TLBFILL 写端口，公共字段和奇偶页字段分别输入。
    input  wire                       we,
    input  wire [$clog2(TLBNUM)-1:0]  w_index,
    input  wire                       w_e,
    input  wire [18:0]                w_vppn,
    input  wire [5:0]                 w_ps,
    input  wire [9:0]                 w_asid,
    input  wire                       w_g,
    input  wire [19:0]                w_ppn0,
    input  wire [1:0]                 w_plv0,
    input  wire [1:0]                 w_mat0,
    input  wire                       w_d0,
    input  wire                       w_v0,
    input  wire [19:0]                w_ppn1,
    input  wire [1:0]                 w_plv1,
    input  wire [1:0]                 w_mat1,
    input  wire                       w_d1,
    input  wire                       w_v1,

    // TLBRD 按索引读整项，同时返回奇页和偶页。
    input  wire [$clog2(TLBNUM)-1:0]  r_index,
    output wire                       r_e,
    output wire [18:0]                r_vppn,
    output wire [5:0]                 r_ps,
    output wire [9:0]                 r_asid,
    output wire                       r_g,
    output wire [19:0]                r_ppn0,
    output wire [1:0]                 r_plv0,
    output wire [1:0]                 r_mat0,
    output wire                       r_d0,
    output wire                       r_v0,
    output wire [19:0]                r_ppn1,
    output wire [1:0]                 r_plv1,
    output wire [1:0]                 r_mat1,
    output wire                       r_d1,
    output wire                       r_v1,

    // CPU 复位时清 E，避免上电后存在未经软件初始化的有效映射。
    input  wire                       resetn
);
localparam INDEX_WD = $clog2(TLBNUM);
localparam PS_4KB   = 6'd12;
localparam PS_4MB   = 6'd21;

reg [TLBNUM-1:0] tlb_e;
reg [TLBNUM-1:0] tlb_ps4MB;
reg [18:0] tlb_vppn [0:TLBNUM-1];
reg [9:0]  tlb_asid [0:TLBNUM-1];
reg        tlb_g    [0:TLBNUM-1];
reg [19:0] tlb_ppn0 [0:TLBNUM-1];
reg [1:0]  tlb_plv0 [0:TLBNUM-1];
reg [1:0]  tlb_mat0 [0:TLBNUM-1];
reg        tlb_d0   [0:TLBNUM-1];
reg        tlb_v0   [0:TLBNUM-1];
reg [19:0] tlb_ppn1 [0:TLBNUM-1];
reg [1:0]  tlb_plv1 [0:TLBNUM-1];
reg [1:0]  tlb_mat1 [0:TLBNUM-1];
reg        tlb_d1   [0:TLBNUM-1];
reg        tlb_v1   [0:TLBNUM-1];

wire [TLBNUM-1:0] match0, match1, inv_match;
wire [TLBNUM-1:0] select0, select1;

genvar i;
generate for (i = 0; i < TLBNUM; i = i + 1) begin : gen_match
    // PS=21 时一项覆盖一对 2 MB 页。VPPN[18:9] 对应 VA[31:22]，
    // VA[21] 用来选奇偶页。4 KB 页则比较完整 VPPN，用 VA[12] 选页。
    wire vpn_match0 = (s0_vppn[18:9] == tlb_vppn[i][18:9]) &&
                      (tlb_ps4MB[i] || (s0_vppn[8:0] == tlb_vppn[i][8:0]));
    wire vpn_match1 = (s1_vppn[18:9] == tlb_vppn[i][18:9]) &&
                      (tlb_ps4MB[i] || (s1_vppn[8:0] == tlb_vppn[i][8:0]));
    wire asid_match0 = s0_asid == tlb_asid[i];
    wire asid_match1 = s1_asid == tlb_asid[i];

    // 查找只检查 E、VPPN 和 G/ASID。页内 V 由翻译逻辑另行判断。
    assign match0[i] = tlb_e[i] && vpn_match0 && (tlb_g[i] || asid_match0);
    assign match1[i] = tlb_e[i] && vpn_match1 && (tlb_g[i] || asid_match1);

    // INVTLB 复用端口 1 的比较结果。所有满足条件的项同拍失效。
    assign inv_match[i] = (invtlb_op == 5'd0 || invtlb_op == 5'd1) ||
                          (invtlb_op == 5'd2 &&  tlb_g[i]) ||
                          (invtlb_op == 5'd3 && !tlb_g[i]) ||
                          (invtlb_op == 5'd4 && !tlb_g[i] && asid_match1) ||
                          (invtlb_op == 5'd5 && !tlb_g[i] && asid_match1 && vpn_match1) ||
                          (invtlb_op == 5'd6 && (tlb_g[i] || asid_match1) && vpn_match1);

    // 多项匹配时保留原实现的行为，选最低索引。
    if (i == 0) begin : gen_first
        assign select0[i] = match0[i];
        assign select1[i] = match1[i];
    end else begin : gen_priority
        assign select0[i] = match0[i] && !(|match0[i-1:0]);
        assign select1[i] = match1[i] && !(|match1[i-1:0]);
    end
end endgenerate

assign s0_found = |match0;
assign s1_found = |match1;

// 用独热选中信号直接选择页字段，索引编码和页字段选择可以并行进行。
wire [INDEX_WD+27-1:0] s0_result [0:TLBNUM-1];
wire [INDEX_WD+27-1:0] s1_result [0:TLBNUM-1];
generate for (i = 0; i < TLBNUM; i = i + 1) begin : gen_select
    localparam [INDEX_WD-1:0] INDEX = i;
    wire [25:0] page0 = {tlb_ppn0[i], tlb_plv0[i], tlb_mat0[i], tlb_d0[i], tlb_v0[i]};
    wire [25:0] page1 = {tlb_ppn1[i], tlb_plv1[i], tlb_mat1[i], tlb_d1[i], tlb_v1[i]};
    wire odd0 = tlb_ps4MB[i] ? s0_vppn[8] : s0_va_bit12;
    wire odd1 = tlb_ps4MB[i] ? s1_vppn[8] : s1_va_bit12;
    assign s0_result[i] = {(INDEX_WD+27){select0[i]}} &
                          {INDEX, tlb_ps4MB[i], (odd0 ? page1 : page0)};
    assign s1_result[i] = {(INDEX_WD+27){select1[i]}} &
                          {INDEX, tlb_ps4MB[i], (odd1 ? page1 : page0)};
end endgenerate

reg [INDEX_WD+27-1:0] s0_selected, s1_selected;
integer n;
always @(*) begin
    s0_selected = 0;
    s1_selected = 0;
    for (n = 0; n < TLBNUM; n = n + 1) begin
        s0_selected = s0_selected | s0_result[n];
        s1_selected = s1_selected | s1_result[n];
    end
end

wire s0_ps4MB, s1_ps4MB;
assign {s0_index, s0_ps4MB, s0_ppn, s0_plv, s0_mat, s0_d, s0_v} = s0_selected;
assign {s1_index, s1_ps4MB, s1_ppn, s1_plv, s1_mat, s1_d, s1_v} = s1_selected;
assign s0_ps = s0_ps4MB ? PS_4MB : PS_4KB;
assign s1_ps = s1_ps4MB ? PS_4MB : PS_4KB;

// 按索引直接读整项。TLBRD 根据 r_e 决定是否向 CSR 回填这些字段。
assign r_e    = tlb_e[r_index];
assign r_vppn = tlb_vppn[r_index];
assign r_ps   = tlb_ps4MB[r_index] ? PS_4MB : PS_4KB;
assign r_asid = tlb_asid[r_index];
assign r_g    = tlb_g[r_index];
assign r_ppn0 = tlb_ppn0[r_index];
assign r_plv0 = tlb_plv0[r_index];
assign r_mat0 = tlb_mat0[r_index];
assign r_d0   = tlb_d0[r_index];
assign r_v0   = tlb_v0[r_index];
assign r_ppn1 = tlb_ppn1[r_index];
assign r_plv1 = tlb_plv1[r_index];
assign r_mat1 = tlb_mat1[r_index];
assign r_d1   = tlb_d1[r_index];
assign r_v1   = tlb_v1[r_index];

// E 与表项内容同拍写入。INVTLB 只清 E，页号与属性留在原位置。
always @(posedge clk) begin
    if (!resetn)
        tlb_e <= {TLBNUM{1'b0}};
    else if (we) begin
        tlb_e[w_index]     <= w_e;
        tlb_ps4MB[w_index] <= w_ps == PS_4MB;
        tlb_vppn[w_index]  <= w_vppn;
        tlb_asid[w_index]  <= w_asid;
        tlb_g[w_index]     <= w_g;
        tlb_ppn0[w_index] <= w_ppn0;
        tlb_plv0[w_index] <= w_plv0;
        tlb_mat0[w_index] <= w_mat0;
        tlb_d0[w_index]   <= w_d0;
        tlb_v0[w_index]   <= w_v0;
        tlb_ppn1[w_index] <= w_ppn1;
        tlb_plv1[w_index] <= w_plv1;
        tlb_mat1[w_index] <= w_mat1;
        tlb_d1[w_index]   <= w_d1;
        tlb_v1[w_index]   <= w_v1;
    end else if (invtlb_valid)
        tlb_e <= tlb_e & ~inv_match;
end

endmodule
