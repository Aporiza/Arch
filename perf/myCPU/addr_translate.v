`include "csr_defs.vh"

// IF 和 EX 各例化一份地址翻译逻辑，共用 CSR 中的翻译配置。
// 直接地址模式下 PA 等于 VA。分页模式下优先匹配 DMW0、DMW1，再使用 TLB。
module addr_translate #(
    parameter FETCH = 0  // 1 为取指，0 为数据访存，用于区分页无效的异常码
) (
    input  wire [31:0] va,
    input  wire        is_store,
    input  wire        paging,
    input  wire [1:0]  plv,
    input  wire [1:0]  direct_mat,
    input  wire [31:0] dmw0,
    input  wire [31:0] dmw1,
    input  wire        tlb_found,
    input  wire [5:0]  tlb_ps,
    input  wire [19:0] tlb_ppn,
    input  wire [1:0]  tlb_plv,
    input  wire [1:0]  tlb_mat,
    input  wire        tlb_d,
    input  wire        tlb_v,
    output wire [31:0] pa,
    output wire [1:0]  mat,
    output wire [5:0]  ecode
);
// DMW 的 VSEG[31:29] 匹配 VA 段号，PLV0/PLV3 使能位控制对应级别是否可用。
wire dmw0_hit = va[31:29] == dmw0[31:29] &&
                ((plv == 2'd0 && dmw0[0]) || (plv == 2'd3 && dmw0[3]));
wire dmw1_hit = va[31:29] == dmw1[31:29] &&
                ((plv == 2'd0 && dmw1[0]) || (plv == 2'd3 && dmw1[3]));
// TLB 已选好奇页或偶页。用该页的 PPN 拼接 VA 的页内偏移。
wire [31:0] page_pa = tlb_ps == 6'd21 ? {tlb_ppn[19:9], va[20:0]} :
                                        {tlb_ppn, va[11:0]};
assign pa = !paging  ? va :
            dmw0_hit ? {dmw0[27:25], va[28:0]} :
            dmw1_hit ? {dmw1[27:25], va[28:0]} : page_pa;
// 访问属性和物理地址走同一个选择路径。
assign mat = !paging  ? direct_mat :
             dmw0_hit ? dmw0[5:4] :
             dmw1_hit ? dmw1[5:4] : tlb_mat;
// 异常按未命中、页无效、特权级不符、写入未置脏页的顺序判断。
// ecode 为零时翻译成功，IF 和 EX 据此决定是否向 SRAM 发请求。
assign ecode = (!paging || dmw0_hit || dmw1_hit) ? 6'b0 :
               !tlb_found ? `ECODE_TLBR :
               !tlb_v ? (FETCH ? `ECODE_PIF : (is_store ? `ECODE_PIS : `ECODE_PIL)) :
               plv > tlb_plv ? `ECODE_PPI :
               is_store && !tlb_d ? `ECODE_PME : 6'b0;
endmodule
