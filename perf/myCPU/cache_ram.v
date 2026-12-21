module cache_tag_ram (
    input  wire        clka,
    input  wire        ena,
    input  wire        wea,
    input  wire [7:0]  addra,
    input  wire [20:0] dina,
    output reg  [20:0] douta
);
(* ram_style = "block" *) reg [20:0] tag_mem [0:255];
always @(posedge clka) begin
    if (ena) begin
        douta <= tag_mem[addra];
        if (wea)
            tag_mem[addra] <= dina;
    end
end
endmodule

module cache_data_bank (
    input  wire        clka,
    input  wire        ena,
    input  wire [3:0]  wea,
    input  wire [7:0]  addra,
    input  wire [31:0] dina,
    output reg  [31:0] douta
);
(* ram_style = "block" *) reg [31:0] data_mem [0:255];
always @(posedge clka) begin
    if (ena)
        douta <= data_mem[addra];
end

genvar lane;
generate for (lane = 0; lane < 4; lane = lane + 1) begin : gen_byte_write
    always @(posedge clka) begin
        if (ena && wea[lane])
            data_mem[addra][lane*8 +: 8] <= dina[lane*8 +: 8];
    end
end endgenerate
endmodule
