// exp22 顶层：五级流水线核心、分离的 ICache/DCache 和 AXI 转接桥。
// 官方 SoC 无外部硬件中断源，在核心端显式接零。
module mycpu_top (
    input wire aclk,
    input wire aresetn,
    output wire [3:0] arid,
    output wire [31:0] araddr,
    output wire [7:0] arlen,
    output wire [2:0] arsize,
    output wire [1:0] arburst,
    output wire [1:0] arlock,
    output wire [3:0] arcache,
    output wire [2:0] arprot,
    output wire arvalid,
    input wire arready,
    input wire [3:0] rid,
    input wire [31:0] rdata,
    input wire [1:0] rresp,
    input wire rlast,
    input wire rvalid,
    output wire rready,
    output wire [3:0] awid,
    output wire [31:0] awaddr,
    output wire [7:0] awlen,
    output wire [2:0] awsize,
    output wire [1:0] awburst,
    output wire [1:0] awlock,
    output wire [3:0] awcache,
    output wire [2:0] awprot,
    output wire awvalid,
    input wire awready,
    output wire [3:0] wid,
    output wire [31:0] wdata,
    output wire [3:0] wstrb,
    output wire wlast,
    output wire wvalid,
    input wire wready,
    input wire [3:0] bid,
    input wire [1:0] bresp,
    input wire bvalid,
    output wire bready,
    output wire [31:0] debug_wb_pc,
    output wire [3:0] debug_wb_rf_we,
    output wire [4:0] debug_wb_rf_wnum,
    output wire [31:0] debug_wb_rf_wdata
);
wire inst_sram_req;
wire inst_sram_addr_ok;
wire inst_sram_data_ok;
wire [31:0] inst_sram_addr;
wire [31:0] inst_sram_rdata;
wire [11:0] inst_page_offset;
wire inst_uncached;
wire inst_rd_req, inst_rd_rdy, inst_ret_valid, inst_ret_last;
wire [2:0] inst_rd_type;
wire [31:0] inst_rd_addr, inst_ret_data;
wire data_uncached;
wire data_rd_req, data_rd_rdy, data_ret_valid, data_ret_last;
wire [2:0] data_rd_type;
wire [31:0] data_rd_addr, data_ret_data;
wire data_wr_req, data_wr_rdy;
wire [2:0] data_wr_type;
wire [31:0] data_wr_addr;
wire [3:0] data_wr_wstrb;
wire [127:0] data_wr_data;
wire data_sram_req;
wire data_sram_wr;
wire [1:0] data_sram_size;
wire [3:0] data_sram_wstrb;
wire data_sram_addr_ok;
wire data_sram_data_ok;
wire [31:0] data_sram_addr;
wire [31:0] data_sram_wdata;
wire [31:0] data_sram_rdata;
mycpu_core u_core (
    .clk(aclk), .resetn(aresetn), .hw_int_in(8'b0),
    .inst_sram_req(inst_sram_req),
    .inst_sram_wr(),
    .inst_sram_size(),
    .inst_sram_wstrb(),
    .inst_sram_addr_ok(inst_sram_addr_ok),
    .inst_sram_data_ok(inst_sram_data_ok),
    .inst_sram_addr(inst_sram_addr),
    .inst_sram_wdata(),
    .inst_sram_rdata(inst_sram_rdata),
    .inst_page_offset(inst_page_offset),
    .inst_uncached(inst_uncached),
    .data_uncached(data_uncached),
    .data_sram_req(data_sram_req),
    .data_sram_wr(data_sram_wr),
    .data_sram_size(data_sram_size),
    .data_sram_wstrb(data_sram_wstrb),
    .data_sram_addr_ok(data_sram_addr_ok),
    .data_sram_data_ok(data_sram_data_ok),
    .data_sram_addr(data_sram_addr),
    .data_sram_wdata(data_sram_wdata),
    .data_sram_rdata(data_sram_rdata),
    .debug_wb_pc(debug_wb_pc), .debug_wb_rf_we(debug_wb_rf_we),
    .debug_wb_rf_wnum(debug_wb_rf_wnum), .debug_wb_rf_wdata(debug_wb_rf_wdata)
);
// IF 先握手送入地址，Cache 再通过 data_ok 返回命中的字或总线回填的目标字。
cache u_icache (
    .clk(aclk), .resetn(aresetn),
    .valid(inst_sram_req), .op(1'b0), .uncached(inst_uncached), .size(2'b10),
    .index(inst_page_offset[11:4]), .tag(inst_sram_addr[31:12]),
    .offset(inst_page_offset[3:0]), .wstrb(4'b0), .wdata(32'b0),
    .addr_ok(inst_sram_addr_ok), .data_ok(inst_sram_data_ok), .rdata(inst_sram_rdata),
    .rd_req(inst_rd_req), .rd_type(inst_rd_type), .rd_addr(inst_rd_addr),
    .rd_rdy(inst_rd_rdy), .ret_valid(inst_ret_valid), .ret_last(inst_ret_last),
    .ret_data(inst_ret_data),
    .wr_req(), .wr_type(), .wr_addr(), .wr_wstrb(), .wr_data(), .wr_rdy(1'b1)
);

cache u_dcache (
    .clk(aclk), .resetn(aresetn),
    .valid(data_sram_req), .op(data_sram_wr), .uncached(data_uncached), .size(data_sram_size),
    .index(data_sram_addr[11:4]), .tag(data_sram_addr[31:12]),
    .offset(data_sram_addr[3:0]), .wstrb(data_sram_wstrb), .wdata(data_sram_wdata),
    .addr_ok(data_sram_addr_ok), .data_ok(data_sram_data_ok), .rdata(data_sram_rdata),
    .rd_req(data_rd_req), .rd_type(data_rd_type), .rd_addr(data_rd_addr),
    .rd_rdy(data_rd_rdy), .ret_valid(data_ret_valid), .ret_last(data_ret_last),
    .ret_data(data_ret_data),
    .wr_req(data_wr_req), .wr_type(data_wr_type), .wr_addr(data_wr_addr),
    .wr_wstrb(data_wr_wstrb), .wr_data(data_wr_data), .wr_rdy(data_wr_rdy)
);

sram_axi_bridge u_bridge (
    .aclk(aclk), .aresetn(aresetn),
    .inst_rd_req(inst_rd_req), .inst_rd_type(inst_rd_type), .inst_rd_addr(inst_rd_addr),
    .inst_rd_rdy(inst_rd_rdy), .inst_ret_valid(inst_ret_valid),
    .inst_ret_last(inst_ret_last), .inst_ret_data(inst_ret_data),
    .data_rd_req(data_rd_req), .data_rd_type(data_rd_type), .data_rd_addr(data_rd_addr),
    .data_rd_rdy(data_rd_rdy), .data_ret_valid(data_ret_valid),
    .data_ret_last(data_ret_last), .data_ret_data(data_ret_data),
    .data_wr_req(data_wr_req), .data_wr_type(data_wr_type), .data_wr_addr(data_wr_addr),
    .data_wr_wstrb(data_wr_wstrb), .data_wr_data(data_wr_data), .data_wr_rdy(data_wr_rdy),
    .arid(arid),
    .araddr(araddr),
    .arlen(arlen),
    .arsize(arsize),
    .arburst(arburst),
    .arlock(arlock),
    .arcache(arcache),
    .arprot(arprot),
    .arvalid(arvalid),
    .arready(arready),
    .rid(rid),
    .rdata(rdata),
    .rresp(rresp),
    .rlast(rlast),
    .rvalid(rvalid),
    .rready(rready),
    .awid(awid),
    .awaddr(awaddr),
    .awlen(awlen),
    .awsize(awsize),
    .awburst(awburst),
    .awlock(awlock),
    .awcache(awcache),
    .awprot(awprot),
    .awvalid(awvalid),
    .awready(awready),
    .wid(wid),
    .wdata(wdata),
    .wstrb(wstrb),
    .wlast(wlast),
    .wvalid(wvalid),
    .wready(wready),
    .bid(bid),
    .bresp(bresp),
    .bvalid(bvalid),
    .bready(bready)
);
endmodule
