module basic_BCD_counter(clk, sync_clr, count_enable, look_ahead_roll_over, BCD_count);

input clk;
input sync_clr;
input count_enable;

output reg look_ahead_roll_over;
output reg [3:0] BCD_count;


always@(posedge clk)
	if (sync_clr == 1'b1)
		BCD_count = 4'b0000;

	else if (count_enable == 1'b1)
		if (BCD_count == 4'd6)
			BCD_count = 4'd0;
		else
			BCD_count = BCD_count + 4'd1;
	else
		BCD_count = BCD_count;

always@(*)
	if ((count_enable == 1'b1) && (BCD_count == 4'd6))
	look_ahead_roll_over = 1'b1;
	else
	look_ahead_roll_over = 1'b0;
	

endmodule