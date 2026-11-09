module BCD_counter(clk, right_number, dg_1, dg_10, dg_100, dg_1000);
input clk;
input right_number;
output [3:0] dg_1;
output [3:0] dg_10;
output [3:0] dg_100;
output [3:0] dg_1000;


wire look_ahead_roll_over_btw1_10;
wire look_ahead_roll_over_btw10_100;
wire look_ahead_roll_over_btw100_1000;
wire rollover100;
wire rollover1000;
assign rollover100 = look_ahead_roll_over_btw1_10 && look_ahead_roll_over_btw10_100;
assign rollover1000 = look_ahead_roll_over_btw1_10 && look_ahead_roll_over_btw10_100 && look_ahead_roll_over_btw100_1000;


basic_BCD_counter basic_BCD_counter_1(
.count_enable(1'b1),
.BCD_count(dg_1),
.sync_clr(right_number),
.clk(clk),
.look_ahead_roll_over(look_ahead_roll_over_btw1_10)
);

basic_BCD_counter basic_BCD_counter_10(
.count_enable(look_ahead_roll_over_btw1_10),
.BCD_count(dg_10),
.sync_clr(right_number),
.clk(clk),
.look_ahead_roll_over(look_ahead_roll_over_btw10_100)
);

basic_BCD_counter basic_BCD_counter_100(
.count_enable(rollover100),
.BCD_count(dg_100),
.sync_clr(right_number),
.clk(clk),
.look_ahead_roll_over(look_ahead_roll_over_btw100_1000)
);

basic_BCD_counter basic_BCD_counter_1000(
.count_enable(rollover1000),
.BCD_count(dg_1000),
.sync_clr(right_number),
.clk(clk),
.look_ahead_roll_over()
);

endmodule