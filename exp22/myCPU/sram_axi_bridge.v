// exp21：ICache 下游接口和类 SRAM 数据口共用一个 AXI 主端口。
// 全桥至多一笔未完成事务，数据端优先。写事务等到 B 握手才释放总线。
module sram_axi_bridge (
    input wire aclk,
    input wire aresetn,
    input wire inst_rd_req,
    input wire [2:0] inst_rd_type,
    input wire [31:0] inst_rd_addr,
    output wire inst_rd_rdy,
    output wire inst_ret_valid,
    output wire inst_ret_last,
    output wire [31:0] inst_ret_data,
    input wire inst_wr_req,
    input wire [2:0] inst_wr_type,
    input wire [31:0] inst_wr_addr,
    input wire [3:0] inst_wr_wstrb,
    input wire [127:0] inst_wr_data,
    output wire inst_wr_rdy,
    input wire data_sram_req,
    input wire data_sram_wr,
    input wire [1:0] data_sram_size,
    input wire [3:0] data_sram_wstrb,
    input wire [31:0] data_sram_addr,
    input wire [31:0] data_sram_wdata,
    output wire data_sram_addr_ok,
    output wire data_sram_data_ok,
    output wire [31:0] data_sram_rdata,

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
    output wire bready
);
localparam IDLE = 3'd0, READ_ADDR = 3'd1, READ_DATA = 3'd2,
           WRITE_SEND = 3'd3, WRITE_RESP = 3'd4, RESPOND = 3'd5;
reg [2:0] state;
reg owner_data;
reg [31:0] addr_buf;
reg [2:0] type_buf;
reg [127:0] wdata_buf;
reg [3:0] wstrb_buf;
reg [1:0] write_beat;
reg [31:0] rdata_buf;
reg aw_pending, w_pending;

// 接收本地握手后锁存地址和事务类型。Cache 脏行写回优先于它的后续读重填。
wire idle = aresetn && state == IDLE;
assign data_sram_addr_ok = idle;
assign inst_wr_rdy = idle && !data_sram_req;
assign inst_rd_rdy = inst_wr_rdy && !inst_wr_req;
wire take_data = data_sram_req && data_sram_addr_ok;
wire take_inst_write = inst_wr_req && inst_wr_rdy;
wire take_inst_read = inst_rd_req && inst_rd_rdy;
wire read_beat = rvalid && rready && rid == arid;
assign inst_ret_valid = read_beat && !owner_data;
assign inst_ret_last = inst_ret_valid && rlast;
assign inst_ret_data = rdata;
assign data_sram_data_ok = aresetn && state == RESPOND && owner_data;
assign data_sram_rdata = rdata_buf;

// 教材 Cache 接口的 type=100 表示 16 字节行，对应四拍、每拍四字节的 INCR。
// 其余类型直接编码单拍访问的字节数，非缓存取指和数据口都使用单拍事务。
wire line_access = type_buf == 3'b100;
wire [3:0] transaction_id = owner_data ? 4'd1 : 4'd0;
assign arid = transaction_id;
assign araddr = addr_buf;
assign arsize = line_access ? 3'd2 : type_buf;
assign arlen = line_access ? 8'd3 : 8'd0;
assign arburst = 2'b01;
assign arlock = 2'b00;
assign arcache = 4'b0;
assign arprot = 3'b0;
assign arvalid = aresetn && state == READ_ADDR;
assign rready = aresetn && state == READ_DATA;
assign awid = transaction_id;
assign awaddr = addr_buf;
assign awsize = arsize;
assign awlen = arlen;
assign awburst = 2'b01;
assign awlock = 2'b00;
assign awcache = 4'b0;
assign awprot = 3'b0;
assign awvalid = aresetn && state == WRITE_SEND && aw_pending;
assign wid = transaction_id;
assign wdata = wdata_buf[write_beat*32 +: 32];
assign wstrb = wstrb_buf;
assign wlast = !line_access || write_beat == 2'd3;
assign wvalid = aresetn && state == WRITE_SEND && w_pending;
assign bready = aresetn && state == WRITE_RESP;

// AW 与 W 独立握手。W 的拍计数只在有效握手时推进，反压时保持数据稳定。
// Cache 逐拍接收 R 通道，数据口沿用寄存后的 data_ok。
always @(posedge aclk) begin
    if (!aresetn) begin
        state <= IDLE;
        owner_data <= 1'b0;
        addr_buf <= 32'b0;
        type_buf <= 3'b0;
        wdata_buf <= 128'b0;
        wstrb_buf <= 4'b0;
        write_beat <= 2'b0;
        rdata_buf <= 32'b0;
        aw_pending <= 1'b0;
        w_pending <= 1'b0;
    end else begin
        case (state)
            IDLE: if (take_data || take_inst_write || take_inst_read) begin
                owner_data <= take_data;
                addr_buf <= take_data ? data_sram_addr :
                            take_inst_write ? inst_wr_addr : inst_rd_addr;
                type_buf <= take_data ? {1'b0, data_sram_size} :
                            take_inst_write ? inst_wr_type : inst_rd_type;
                if ((take_data && data_sram_wr) || take_inst_write) begin
                    wdata_buf <= take_data ? {96'b0, data_sram_wdata} : inst_wr_data;
                    wstrb_buf <= take_data ? data_sram_wstrb : inst_wr_wstrb;
                    write_beat <= 2'b0;
                    aw_pending <= 1'b1;
                    w_pending <= 1'b1;
                    state <= WRITE_SEND;
                end else
                    state <= READ_ADDR;
            end
            READ_ADDR: if (arvalid && arready)
                state <= READ_DATA;
            READ_DATA: if (read_beat && rlast) begin
                rdata_buf <= rdata;
                state <= owner_data ? RESPOND : IDLE;
            end
            WRITE_SEND: begin
                if (awvalid && awready) aw_pending <= 1'b0;
                if (wvalid && wready) begin
                    if (wlast)
                        w_pending <= 1'b0;
                    else
                        write_beat <= write_beat + 1'b1;
                end
                if ((!aw_pending || awready) && (!w_pending || (wready && wlast)))
                    state <= WRITE_RESP;
            end
            WRITE_RESP: if (bvalid && bready && bid == transaction_id) begin
                rdata_buf <= 32'b0;
                state <= owner_data ? RESPOND : IDLE;
            end
            RESPOND: state <= IDLE;
            default: state <= IDLE;
        endcase
    end
end
endmodule
