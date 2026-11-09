module hex_display_driver(hex_digit, hex_segments);

input [3:0] hex_digit;
output [6:0] hex_segments;
reg [6:0] hex_segments;

always@*
case(hex_digit)
4'd0: hex_segments = 7'b1000000;
4'd1: hex_segments = 7'b1111001;
4'd2: hex_segments = 7'b0100100;
4'd3: hex_segments = 7'b0110000;
4'd4: hex_segments = 7'b0011001;
4'd5: hex_segments = 7'b0010010;
4'd6: hex_segments = 7'b0000011;
4'd7: hex_segments = 7'b1111000;
4'd8: hex_segments = 7'b0000000;
4'd9: hex_segments = 7'b0010000;
4'd10: hex_segments = 7'b0001000;
4'd11: hex_segments = 7'b0000011;
4'd12: hex_segments = 7'b1000110;
4'd13: hex_segments = 7'b0100001;
4'd14: hex_segments = 7'b0000110;
4'd15: hex_segments = 7'b0001110;
endcase
endmodule
