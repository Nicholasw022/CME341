module LFSR(
input wire clk,
input wire load_data,
output reg q15
);

wire [15:0] data;
wire d0;
reg [15:0] q;

assign data <= 16'HFFFF;


always @ (posedge clk)
if (load_data)
q[15:0] <= data[15:0];
else
q <= {q[14:0],d0};


always@*
d0 <= q[1] ^ q[2] ^ q[4] ^ q[15] ; 


always@*
q15 <= q[15];


always@(posedge)
counter = counter + 1;

endmodule