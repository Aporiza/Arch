// ICache 只读，DCache 的读、写共用同一个 AXI 主端口。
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
    input wire data_rd_req,
    input wire [2:0] data_rd_type,
    input wire [31:0] data_rd_addr,
    output wire data_rd_rdy,
    output wire data_ret_valid,
    output wire data_ret_last,
    output wire [31:0] data_ret_data,
    input wire data_wr_req,
    input wire [2:0] data_wr_type,
    input wire [31:0] data_wr_addr,
    input wire [3:0] data_wr_wstrb,
    input wire [127:0] data_wr_data,
    output wire data_wr_rdy,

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
           WRITE_SEND = 3'd3, WRITE_RESP = 3'd4;
reg [2:0] state;
reg owner_data;
reg [31:0] addr_buf;
reg [2:0] type_buf;
reg [127:0] wdata_buf;
reg [3:0] wstrb_buf;
reg [1:0] write_beat;
reg aw_pending, w_pending;

// 接收本地握手后锁存地址和事务类型。Cache 脏行写回优先于它的后续读重填。
wire idle = aresetn && state == IDLE;
assign data_wr_rdy = idle;
assign data_rd_rdy = idle && !data_wr_req;
assign inst_rd_rdy = data_rd_rdy && !data_rd_req;
wire take_data_write = data_wr_req && data_wr_rdy;
wire take_data_read = data_rd_req && data_rd_rdy;
wire take_inst_read = inst_rd_req && inst_rd_rdy;
wire read_beat = rvalid && rready && rid == arid;
assign inst_ret_valid = read_beat && !owner_data;
assign inst_ret_last = inst_ret_valid && rlast;
assign inst_ret_data = rdata;
assign data_ret_valid = read_beat && owner_data;
assign data_ret_last = data_ret_valid && rlast;
assign data_ret_data = rdata;

// 教材 Cache 接口的 type=100 表示 16 字节行，对应四拍、每拍四字节的 INCR。
// 其余类型直接编码非缓存单拍访问的宽度。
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
// R 通道逐拍送回发起请求的 Cache。收到 B 之前不接收后续事务，保证强序。
always @(posedge aclk) begin
    if (!aresetn) begin
        state <= IDLE;
        owner_data <= 1'b0;
        addr_buf <= 32'b0;
        type_buf <= 3'b0;
        wdata_buf <= 128'b0;
        wstrb_buf <= 4'b0;
        write_beat <= 2'b0;
        aw_pending <= 1'b0;
        w_pending <= 1'b0;
    end else begin
        case (state)
            IDLE: if (take_data_write || take_data_read || take_inst_read) begin
                owner_data <= take_data_write || take_data_read;
                addr_buf <= take_data_write ? data_wr_addr :
                            take_data_read ? data_rd_addr : inst_rd_addr;
                type_buf <= take_data_write ? data_wr_type :
                            take_data_read ? data_rd_type : inst_rd_type;
                if (take_data_write) begin
                    wdata_buf <= data_wr_data;
                    wstrb_buf <= data_wr_wstrb;
                    write_beat <= 2'b0;
                    aw_pending <= 1'b1;
                    w_pending <= 1'b1;
                    state <= WRITE_SEND;
                end else
                    state <= READ_ADDR;
            end
            READ_ADDR: if (arvalid && arready)
                state <= READ_DATA;
            READ_DATA: if (read_beat && rlast)
                state <= IDLE;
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
            WRITE_RESP: if (bvalid && bready && bid == transaction_id)
                state <= IDLE;
            default: state <= IDLE;
        endcase
    end
end
endmodule
