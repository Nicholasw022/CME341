module computational_unitQ7(
  input wire        clk, //top level
  input wire        sync_reset, //top level
  input wire  [3:0] ir_nibble, //ID
  input wire [3:0] source_sel, //ID
  input wire [8:0] reg_en, //ID
  input wire y_sel, x_sel, i_sel, //ID
  input wire [3:0] dm, i_pins,
  output reg zero_flag, 
  output reg [3:0] data_bus,
  output reg [3:0] x0, x1, y0, y1, r, m, i, o_reg,
  output reg [3:0] x, y, m_sum,
  output reg [7:0] from_CU
);

  reg [3:0] i_sel_out;
  reg [3:0] alu_out;
  reg alu_out_eq_0;
  reg [2:0] alu_function;
  reg ir_3;
  reg reset_output;
  reg [7:0] multxy;
  reg [3:0] pm_data;

always@*
from_CU = 8'H00;

reg [3:0] top;
reg [3:0] mid;
reg [3:0] bot;
reg pop;
reg push;

always@*
if (reg_en[1])
push = 1'b1;
else
push = 1'b0;

always@*
if(x_sel == 1'b1 && reg_en[4])
pop = 1'b1;
else
pop = 1'b0;

always@(posedge clk)
if (sync_reset)
x1 = 4'H0;
else if(push)
x1 = data_bus;
else if(pop)
x1 = top;
else
x1 = x1;

always@(posedge clk)
if (sync_reset)
top = 4'H0;
else if(push)
top = x1;
else if(pop)
top = mid;
else
top = top;

always@(posedge clk)
if (sync_reset)
mid = 4'H0;
else if(push)
mid = top;
else if(pop)
mid = bot;
else
mid = mid;

always@(posedge clk)
if (sync_reset)
bot = 4'H0;
else if(push)
bot = x1;
else if(pop)
bot = 4'H0;
else
bot = bot;

//Sum of i and m
always@*
m_sum = m + i;

//alu_function
always@*
alu_function = ir_nibble[2:0];

//ir[3]
always@*
ir_3 = ir_nibble[3];

//pm_data
always@*
pm_data = ir_nibble[3:0];

// 16 to 4 multiplexer
always@*
if (source_sel == 4'd0)
data_bus = x0;
else if (source_sel == 4'd1)
data_bus = x1;
else if (source_sel == 4'd2)
data_bus = y0;
else if (source_sel == 4'd3)
data_bus = y1;
else if (source_sel == 4'd4)
data_bus = r;
else if (source_sel == 4'd5)
data_bus = m;
else if (source_sel == 4'd6)
data_bus = i;
else if (source_sel == 4'd7)
data_bus = dm;
else if (source_sel == 4'd8)
data_bus = pm_data;
else if (source_sel == 4'd9)
data_bus = i_pins;
else 
data_bus = 4'd0;

//x0 register
always@(posedge clk)
if (reg_en[0] == 1'b1)
x0 = data_bus;
else
x0 = x0;

//x1 register
//always@(posedge clk)
//if (reg_en[1] == 1'b1)
//x1 = data_bus;
//else
//x1 = x1;

//y0 register
always@(posedge clk)
if (reg_en[2] == 1'b1)
y0 = data_bus;
else
y0 = y0;

//y1 register
always@(posedge clk)
if (reg_en[3] == 1'b1)
y1 = data_bus;
else
y1 = y1;

//r register
always@(posedge clk)
if (reg_en[4] == 1'b1)
r = alu_out;
else
r = r;

//zero_flag register
//always@(posedge clk)
//if (reg_en[4] == 1'b1)
//zero_flag = alu_out_eq_0;
//else
//zero_flag = zero_flag;

//m register
always@(posedge clk)
if (reg_en[5] == 1'b1)
m = data_bus;
else
m = m;

//i register
always@(posedge clk)
if (reg_en[6] == 1'b1)
i = i_sel_out;
else
i = i;


//o_reg register
always@(posedge clk)
if (reg_en[8] == 1'b1)
o_reg = data_bus;
else
o_reg = o_reg;

//================================================================================
//Multiplexers 
//================================================================================

//i_sel multiplexer
always@*
if(i_sel == 1'b0)
i_sel_out = data_bus;
else
i_sel_out = m_sum;

//x_sel multiplexer
always@*
if(x_sel == 1'b0)
x = x0;
else
x = x1;

//y_sel multiplexer
always@*
if(y_sel == 1'b0)
y = y0;
else
y = r;


//================================================================================
//ALU
//================================================================================
//ALU function
//000 & ir[3]==0: r= -x
//000 & ir[3]==1: r= r
//001: r= x-y
//010: r= x+y
//011: r = most significant nibble of x*y 
//100:r = least significant nibble of x*y multiplication using unsigned arguments
//101: r= x^y
//110: r= x&y
//111 & ir[3]==0: r=~x, r gets ones complement of x.
//111 & ir[3]==1: r=r, zero_flag=zero_flag, ir[4] does not matter




//zero_flag
always@(posedge clk)
if(sync_reset)
zero_flag = 1'b1;
else if (alu_out == 4'b0000 && reg_en[4] == 1'b1)
zero_flag = 1'b1;
else if (alu_out != 4'b0000 && reg_en[4] == 1'b1)
zero_flag = 1'b0;
else if (alu_function == 3'b000 && ir_3 == 1'b1)
zero_flag = zero_flag;
else if (alu_function == 3'b111 && ir_3 == 1'b1)
zero_flag = zero_flag;
else
zero_flag = zero_flag;

always@*
multxy = x*y;


//alu_out
always@*
if(sync_reset)
alu_out = 4'H0;
else if (alu_function == 3'b000 && ir_3 == 1'b0)
alu_out = -x;
else if (alu_function == 3'b000 && ir_3 == 1'b1)// NOOP
alu_out = r;
else if (alu_function == 3'b001)
alu_out = x-y;
else if (alu_function == 3'b010)
alu_out = x+y;
else if (alu_function == 3'b011)
alu_out = multxy[7:4];
else if (alu_function == 3'b100)
alu_out = multxy[3:0];
else if (alu_function == 3'b101)
alu_out = x^y;
else if (alu_function == 3'b110)
alu_out = x&y;
else if (alu_function == 3'b111 && ir_3 == 1'b0)
alu_out = ~x;
else if (alu_function == 3'b111 && ir_3 == 1'b1)// NOOP
alu_out = r;




endmodule



