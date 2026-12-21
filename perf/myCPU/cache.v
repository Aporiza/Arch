// 两路组相联 Cache。每路 256 组，每行 4 个 32 位字。
module cache (
    input  wire         clk,
    input  wire         resetn,
    input  wire         valid,
    input  wire         op,
    input  wire         uncached,
    input  wire [1:0]   size,
    input  wire [7:0]   index,
    input  wire [19:0]  tag,
    input  wire [3:0]   offset,
    input  wire [3:0]   wstrb,
    input  wire [31:0]  wdata,
    output wire         addr_ok,
    output wire         data_ok,
    output wire [31:0]  rdata,

    output wire         rd_req,
    output wire [2:0]   rd_type,
    output wire [31:0]  rd_addr,
    input  wire         rd_rdy,
    input  wire         ret_valid,
    input  wire         ret_last,
    input  wire [31:0]  ret_data,
    output wire         wr_req,
    output wire [2:0]   wr_type,
    output wire [31:0]  wr_addr,
    output wire [3:0]   wr_wstrb,
    output wire [127:0] wr_data,
    input  wire         wr_rdy
);

localparam INIT = 3'd0, IDLE = 3'd1, LOOKUP = 3'd2,
           MISS = 3'd3, REPLACE = 3'd4, REFILL = 3'd5;
reg [2:0] state;
reg [7:0] init_index;

// Request Buffer 保留已握手的请求，直到命中或重填完成。
reg        req_op;
reg        req_uncached;
reg [7:0]  req_index;
reg [19:0] req_tag;
reg [3:0]  req_offset;
reg [1:0]  req_size;
wire [1:0] req_word = req_offset[3:2];
reg [3:0]  req_strb;
reg [31:0] req_data;

reg         wb_valid;
reg         wb_way;
reg [7:0]   wb_index;
reg [1:0]   wb_word;
reg [3:0]   wb_strb;
reg [31:0]  wb_data;

reg        victim_way;
reg        victim_dirty;
reg [19:0] victim_tag;
reg        write_pending;
reg [1:0]  refill_word;

wire [20:0]  tag_q [0:1];       // {valid, tag}
wire [127:0] bank_q [0:1];      // bank 0 位于最低 32 位
wire [1:0]   dirty;
reg          lru [0:255];       // 两路均有效时，记录下次替换哪一路
wire hit0 = tag_q[0] == {1'b1, req_tag};
wire hit1 = tag_q[1] == {1'b1, req_tag};
wire hit  = !req_uncached && (hit0 || hit1);
wire next_victim = !tag_q[0][20] ? 1'b0 :
                   !tag_q[1][20] ? 1'b1 : lru[req_index];

// 前一笔 store 正在查表时挡住同字 RAW。Write Buffer 占用单端口
// bank 的写端口时，任何需要读该 bank 的新 load 都要等一拍。
wire read_conflict = !op &&
    ((state == LOOKUP && req_op && req_index == index &&
      req_tag == tag && req_word == offset[3:2]) ||
     (wb_valid && wb_word == offset[3:2]));
wire lookup_read = (state == IDLE || state == LOOKUP) && valid && !read_conflict;
assign addr_ok = resetn && (state == IDLE || (state == LOOKUP && hit)) && !read_conflict;
wire accept = valid && addr_ok;
wire hit_write = state == LOOKUP && hit && req_op;
wire refill_beat = state == REFILL && ret_valid;
wire refill_done = refill_beat && ret_last;
wire requested_beat = refill_beat && (req_uncached || refill_word == req_word);
assign data_ok = resetn && ((state == LOOKUP && (hit || req_op)) ||
                            (requested_beat && !req_op));
wire [127:0] hit_line = hit1 ? bank_q[1] : bank_q[0];
assign rdata = state == REFILL ? ret_data : hit_line[req_word*32 +: 32];

// 非缓存访问保留原始地址、宽度和字节使能。非缓存写只发单拍写，不读回。
wire [31:0] req_addr = {req_tag, req_index, req_offset};
wire uncached_store = req_uncached && req_op;
wire need_write = req_uncached ? req_op : victim_dirty;
assign wr_req   = resetn && write_pending;
assign wr_type  = req_uncached ? {1'b0, req_size} : 3'b100;
assign wr_addr  = req_uncached ? req_addr : {victim_tag, req_index, 4'b0};
assign wr_wstrb = req_uncached ? req_strb : 4'b1111;
assign wr_data  = req_uncached ? {96'b0, req_data} : bank_q[victim_way];
assign rd_req   = resetn && state == REPLACE && !uncached_store && !write_pending;
assign rd_type  = req_uncached ? {1'b0, req_size} : 3'b100;
assign rd_addr  = req_uncached ? req_addr : {req_tag, req_index, 4'b0};

always @(posedge clk) begin
    if (!resetn) begin
        state         <= INIT;
        init_index    <= 8'd0;
        wb_valid      <= 1'b0;
        write_pending <= 1'b0;
        refill_word   <= 2'd0;
    end else begin
        if (accept) begin
            req_op    <= op;
            req_uncached <= uncached;
            req_index <= index;
            req_tag   <= tag;
            req_offset <= offset;
            req_size   <= size;
            req_strb  <= wstrb;
            req_data  <= wdata;
        end
        wb_valid <= hit_write;
        if (hit_write) begin
            wb_way   <= hit1;
            wb_index <= req_index;
            wb_word  <= req_word;
            wb_strb  <= req_strb;
            wb_data  <= req_data;
        end
        case (state)
            INIT: begin
                init_index <= init_index + 1'b1;
                if (&init_index)
                    state <= IDLE;
            end
            IDLE: if (accept) state <= LOOKUP;
            LOOKUP: begin
                if (req_uncached) begin
                    state <= req_op ? MISS : REPLACE;
                end else if (!hit) begin
                    victim_way   <= next_victim;
                    victim_tag   <= tag_q[next_victim][19:0];
                    victim_dirty <= tag_q[next_victim][20] && dirty[next_victim];
                    state        <= MISS;
                end else if (!accept)
                    state <= IDLE;
            end
            MISS: if (!need_write || wr_rdy) begin
                // 脏行在这一拍同步读出，包含最近的命中写。
                write_pending <= need_write;
                state <= REPLACE;
            end
            REPLACE: begin
                if (wr_req && wr_rdy) begin
                    write_pending <= 1'b0;
                    if (uncached_store)
                        state <= IDLE;
                end
                if (rd_req && rd_rdy) begin
                    refill_word <= 2'd0;
                    state <= REFILL;
                end
            end
            REFILL: if (refill_beat) begin
                refill_word <= refill_word + 1'b1;
                if (ret_last)
                    state <= IDLE;
            end
            default: state <= INIT;
        endcase
    end
end

always @(posedge clk) begin
    if (state == INIT)
        lru[init_index] <= 1'b0;
    else if (state == LOOKUP && hit)
        lru[req_index] <= !hit1;
    else if (refill_done && !req_uncached)
        lru[req_index] <= !victim_way;
end

wire [31:0] byte_mask = {{8{req_strb[3]}}, {8{req_strb[2]}},
                         {8{req_strb[1]}}, {8{req_strb[0]}}};
wire [31:0] refill_data = (req_op && refill_word == req_word)
                        ? (ret_data & ~byte_mask) | (req_data & byte_mask)
                        : ret_data;

genvar way, bank;
generate for (way = 0; way < 2; way = way + 1) begin : ways
    reg        dirty_bits [0:255];
    wire install = refill_done && !req_uncached && victim_way == way;
    wire [7:0] tag_addr = state == INIT ? init_index : install ? req_index : index;
    wire tag_write = state == INIT || install;
    cache_tag_ram u_tag_ram (
        .clka  (clk),
        .ena   (tag_write || lookup_read),
        .wea   (tag_write),
        .addra (tag_addr),
        .dina  (state == INIT ? 21'b0 : {1'b1, req_tag}),
        .douta (tag_q[way])
    );
    always @(posedge clk) begin
        if (state == INIT)
            dirty_bits[init_index] <= 1'b0;
        else if (install)
            dirty_bits[req_index] <= req_op;
        else if (hit_write && hit1 == way)
            dirty_bits[req_index] <= 1'b1;
    end
    assign dirty[way] = dirty_bits[req_index];

    for (bank = 0; bank < 4; bank = bank + 1) begin : banks
        wire store = wb_valid && wb_way == way && wb_word == bank;
        wire fill  = refill_beat && !req_uncached && victim_way == way && refill_word == bank;
        wire read_victim = state == MISS && !req_uncached && victim_dirty && victim_way == way;
        wire read_word = lookup_read && !op && offset[3:2] == bank;
        wire [7:0] addr = store ? wb_index : (fill || read_victim) ? req_index : index;
        wire [3:0] enables = fill ? 4'b1111 : store ? wb_strb : 4'b0;
        wire [31:0] value = fill ? refill_data : wb_data;
        cache_data_bank u_data_ram (
            .clka  (clk),
            .ena   ((|enables) || read_victim || read_word),
            .wea   (enables),
            .addra (addr),
            .dina  (value),
            .douta (bank_q[way][bank*32 +: 32])
        );
    end
end endgenerate
endmodule
