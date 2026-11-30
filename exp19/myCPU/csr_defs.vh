// CSR 编号和异常标志集中定义，流水总线不再依赖散落的数字位号。
`ifndef MYCPU_CSR_DEFS_VH
`define MYCPU_CSR_DEFS_VH

`define CSR_CRMD      14'h0000
`define CSR_PRMD      14'h0001
`define CSR_ECFG      14'h0004
`define CSR_ESTAT     14'h0005
`define CSR_ERA       14'h0006
`define CSR_BADV      14'h0007
`define CSR_EENTRY    14'h000c
`define CSR_TLBIDX    14'h0010
`define CSR_TLBEHI    14'h0011
`define CSR_TLBELO0   14'h0012
`define CSR_TLBELO1   14'h0013
`define CSR_ASID      14'h0018
`define CSR_SAVE0     14'h0030
`define CSR_SAVE1     14'h0031
`define CSR_SAVE2     14'h0032
`define CSR_SAVE3     14'h0033
`define CSR_TID       14'h0040
`define CSR_TCFG      14'h0041
`define CSR_TVAL      14'h0042
`define CSR_TICLR     14'h0044
`define CSR_TLBRENTRY 14'h0088
`define CSR_DMW0      14'h0180
`define CSR_DMW1      14'h0181

// CSR 总线从 ID 传到 WB。
// [88:84] 为 TLB 操作位，[83:82] 为计数器读取标志。
// [81:0] 为 {csr_re, csr_we, ertn, syscall, csr_num, wmask, wdata}。
`define CSR_BUS_WD    89
`define CSR_BUS_RE    81
`define CSR_BUS_WE    80
`define CSR_BUS_ERTN  79
// 五个 TLB 操作位按 TLBSRCH、TLBRD、TLBWR、TLBFILL、INVTLB 排列。
`define CSR_BUS_SRCH  88
`define CSR_BUS_RD    87
`define CSR_BUS_WR    86
`define CSR_BUS_FILL  85
`define CSR_BUS_INV   84

// 异常总线 [43:38] 为扩展异常码，包含地址翻译和指令特权级异常。
// [37:32] 为原有异常标志，[31:0] 为异常对应的虚地址或指令 PC。
// 扩展异常码为零时，由原有标志判断是否存在异常。
`define EX_FLAGS_WD   6
`define EX_BUS_WD     44
`define EX_INT        5
`define EX_ADEF       4
`define EX_ALE        3
`define EX_SYS        2
`define EX_BRK        1
`define EX_INE        0

`define ECODE_INT     6'h00
`define ECODE_PIL     6'h01
`define ECODE_PIS     6'h02
`define ECODE_PIF     6'h03
`define ECODE_PME     6'h04
`define ECODE_PPI     6'h07
`define ECODE_ADE     6'h08
`define ECODE_ALE     6'h09
`define ECODE_SYS     6'h0b
`define ECODE_BRK     6'h0c
`define ECODE_INE     6'h0d
`define ECODE_IPE     6'h0e
`define ECODE_TLBR    6'h3f
`define ESUBCODE_ADEF 9'b0

`endif

