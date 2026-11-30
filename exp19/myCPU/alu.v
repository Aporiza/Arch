// 组合运算单元。完整结果送 EX/MEM，普通运算结果单独送 EX 前递。
module alu(
  // [11:0] 为原有算术逻辑操作，[14:12] 为乘法；[18:15] 由 EX 除法器处理。
  input  wire [18:0] alu_op,
  input  wire [31:0] alu_src1,
  input  wire [31:0] alu_src2,
  output wire [31:0] alu_result,
  output wire [31:0] alu_base_result
);

wire op_add;
wire op_sub;
wire op_slt;
wire op_sltu;
wire op_and;
wire op_nor;
wire op_or;
wire op_xor;
wire op_sll;
wire op_srl;
wire op_sra;
wire op_lui;
wire op_mul;
wire op_mulh;
wire op_mulhu;

// ID 传入独热运算控制位。
assign op_add  = alu_op[ 0];
assign op_sub  = alu_op[ 1];
assign op_slt  = alu_op[ 2];
assign op_sltu = alu_op[ 3];
assign op_and  = alu_op[ 4];
assign op_nor  = alu_op[ 5];
assign op_or   = alu_op[ 6];
assign op_xor  = alu_op[ 7];
assign op_sll  = alu_op[ 8];
assign op_srl  = alu_op[ 9];
assign op_sra  = alu_op[10];
assign op_lui  = alu_op[11];
assign op_mul  = alu_op[12];
assign op_mulh = alu_op[13];
assign op_mulhu = alu_op[14];

wire [31:0] add_sub_result;
wire [31:0] slt_result;
wire [31:0] sltu_result;
wire [31:0] and_result;
wire [31:0] nor_result;
wire [31:0] or_result;
wire [31:0] xor_result;
wire [31:0] lui_result;
wire [31:0] sll_result;
wire [63:0] sr64_result;
wire [31:0] sr_result;

// 乘法先将 32 位操作数扩展为 33 位有符号数：
// 有符号乘法复制符号位，无符号乘法最高位补 0。
// 这样可分别得到正确的有符号/无符号高 32 位乘积。
wire signed [32:0] signed_src1_33   = {alu_src1[31], alu_src1};
wire signed [32:0] signed_src2_33   = {alu_src2[31], alu_src2};
wire signed [32:0] unsigned_src1_33 = {1'b0, alu_src1};
wire signed [32:0] unsigned_src2_33 = {1'b0, alu_src2};

wire signed [65:0] signed_product_66 = signed_src1_33 * signed_src2_33;
wire signed [65:0] unsigned_product_66 = unsigned_src1_33 * unsigned_src2_33;

// mul.w 的低 32 位对两种乘法相同；高位指令取对应乘积的高 32 位。
wire [31:0] mul_result   = signed_product_66[31:0];
wire [31:0] mulh_result  = signed_product_66[63:32];
wire [31:0] mulhu_result = unsigned_product_66[63:32];

// 加法、减法和大小比较共用 32 位加法器。
wire [31:0] adder_a;
wire [31:0] adder_b;
wire        adder_cin;
wire [31:0] adder_result;
wire        adder_cout;

assign adder_a   = alu_src1;
assign adder_b   = (op_sub | op_slt | op_sltu) ? ~alu_src2 : alu_src2;
assign adder_cin = (op_sub | op_slt | op_sltu) ? 1'b1      : 1'b0;
assign {adder_cout, adder_result} = adder_a + adder_b + adder_cin;

assign add_sub_result = adder_result;

// 有符号比较先区分操作数符号，符号相同时再看差值的符号。
assign slt_result[31:1] = 31'b0;
assign slt_result[0]    = (alu_src1[31] & ~alu_src2[31])
                        | ((alu_src1[31] ~^ alu_src2[31]) & adder_result[31]);

// 无符号减法没有进位时发生借位，说明第一个操作数更小。
assign sltu_result[31:1] = 31'b0;
assign sltu_result[0]    = ~adder_cout;

// 按位逻辑。LU12I 的高位立即数已在 ID 组装好。
assign and_result = alu_src1 & alu_src2;
assign or_result  = alu_src1 | alu_src2;
assign nor_result = ~or_result;
assign xor_result = alu_src1 ^ alu_src2;
assign lui_result = alu_src2;

// 位移量取第二操作数的低五位。逻辑右移补零，算术右移补符号位。
assign sll_result = alu_src1 << alu_src2[4:0];
assign sr64_result = {{32{op_sra & alu_src1[31]}}, alu_src1[31:0]} >> alu_src2[4:0];
assign sr_result   = sr64_result[31:0];

// 普通运算单独输出，EX 到 ID 的前递路径无需经过乘积选择。
assign alu_base_result = ({32{op_add|op_sub}} & add_sub_result)
                       | ({32{op_slt       }} & slt_result)
                       | ({32{op_sltu      }} & sltu_result)
                       | ({32{op_and       }} & and_result)
                       | ({32{op_nor       }} & nor_result)
                       | ({32{op_or        }} & or_result)
                       | ({32{op_xor       }} & xor_result)
                       | ({32{op_lui       }} & lui_result)
                       | ({32{op_sll       }} & sll_result)
                       | ({32{op_srl|op_sra}} & sr_result);

assign alu_result = alu_base_result
                  | ({32{op_mul      }} & mul_result)
                  | ({32{op_mulh     }} & mulh_result)
                  | ({32{op_mulhu    }} & mulhu_result);

endmodule
