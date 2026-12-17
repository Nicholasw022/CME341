module instruction_decoderQ1(
  input wire        clk, 
  input wire        sync_reset,
  input wire  [7:0] next_instr,
  output wire [3:0] ir_nibble,
  output reg [8:0] reg_en,
  output reg [3:0] source_sel,
  output reg y_sel,
  output reg x_sel,
  output reg i_sel,
  output reg jmp,
  output reg jmp_nz,
  output reg [7:0] from_ID,
  output reg [7:0] ir,
  output reg NOPC8, NOPCF, NOPD8, NOPDF,
  output reg specjmp
);
reg [7:0] counter;
reg counter_en;
reg counter7_before;

always@(posedge clk)
counter7_before = counter[7];

always@*
from_ID = counter;
//jump or no
always @*
if (sync_reset)
specjmp = 1'b0;
else if (counter7_before == 1'b1 && counter[7] == 1'b0 && counter_en)
specjmp = 1'b1;
else
specjmp = 1'b0;

//counter
always@(posedge clk)
if(sync_reset)
counter = 8'HE0;
else if(NOPDF)
counter = 8'HDD;
else if (counter_en)
counter = counter + 8'H05;
else
counter = counter;
//counter_en
always@(posedge clk)
if(sync_reset)
counter_en = 1'b0;
else if(NOPDF)
counter_en = 1'b0;
else if (NOPC8)
counter_en = 1'b1;
else if (NOPD8)
counter_en = 1'b0;
else
counter_en = counter_en;

//Defining the NOOP instructions
always @ *
if (ir == 8'hC8)
	NOPC8 = 1'b1;
else
	NOPC8 = 1'b0;

always @ *	
if (ir == 8'hCF)
	NOPCF = 1'b1;
else
	NOPCF = 1'b0;

always @ *
if (ir == 8'hD8)
	NOPD8 = 1'b1;
else
	NOPD8 = 1'b0;
	
always @ *
if (ir == 8'hDF)
	NOPDF = 1'b1;
else
	NOPDF = 1'b0;

always@(posedge clk)
ir = next_instr;

assign ir_nibble = ir[3:0];
//source select
always@(*)
if (sync_reset)
	source_sel = 4'd10;
else if (ir[7] == 1'b0)
	source_sel = 4'd8;
else 
//mov
	if (ir[6] == 1'b0)
		if (ir[5:3] == ir[2:0] && ir[2:0] != 3'b100)
			source_sel = 4'd9;
		else if (ir[5:3] == ir[2:0] && ir[2:0] == 3'b100)
		//r as source
			source_sel = 4'd4;
		else if (ir[2:0] == 3'b000)
			source_sel = 4'd0;
		else if (ir[2:0] == 3'b001)
			source_sel = 4'd1;
		else if (ir[2:0] == 3'b010)
			source_sel = 4'd2;
		else if (ir[2:0] == 3'b011)
			source_sel = 4'd3;
		else if (ir[2:0] == 3'b100)
		//r as source
			source_sel = 4'd4;
		else if (ir[2:0] == 3'b101)
			source_sel = 4'd5;
		else if (ir[2:0] == 3'b110)
			source_sel = 4'd6;
		else 
			source_sel = 4'd7;
	else
		source_sel = 4'd10;

//reg_en 0 x0 logic
		
always@(*)
if (sync_reset)
reg_en[0] = 1'b1;
else if (ir[6:4] == 3'b000 && ir[7] == 1'b0)//load
reg_en[0] = 1'b1;
else if (ir[5:3] == 3'b000 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov
reg_en[0] = 1'b1;
else
reg_en[0] = 1'b0;

//reg_en 1 x1 logic
		
always@(*)
if (sync_reset)
reg_en[1] = 1'b1;
else if (ir[6:4] == 3'b001 && ir[7] == 1'b0)//load
reg_en[1] = 1'b1;
else if (ir[5:3] == 3'b001 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov
reg_en[1] = 1'b1;
else
reg_en[1] = 1'b0;

//reg_en 2 y0 logic
		
always@(*)
if (sync_reset)
reg_en[2] = 1'b1;
else if (ir[6:4] == 3'b010 && ir[7] == 1'b0)//load
reg_en[2] = 1'b1;
else if (ir[5:3] == 3'b010 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov
reg_en[2] = 1'b1;
else
reg_en[2] = 1'b0;

//reg_en 3 y1 logic
		
always@(*)
if (sync_reset)
reg_en[3] = 1'b1;
else if (ir[6:4] == 3'b011 && ir[7] == 1'b0)//load
reg_en[3] = 1'b1;
else if (ir[5:3] == 3'b011 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov
reg_en[3] = 1'b1;
else
reg_en[3] = 1'b0;


//reg_en 4 (r/zero) logic
		
always@(*)
if (sync_reset)
reg_en[4] = 1'b1;
else if (ir[7:5] == 3'b110)
reg_en[4] = 1'b1;
else
reg_en[4] = 1'b0;

//reg_en 5 m logic
		
always@(*)
if (sync_reset)
reg_en[5] = 1'b1;
else if (ir[6:4] == 3'b101 && ir[7] == 1'b0)//load
reg_en[5] = 1'b1;
else if (ir[5:3] == 3'b101 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov
reg_en[5] = 1'b1;
else
reg_en[5] = 1'b0;



//reg_en 6 i logic
		
always@(*)
if (sync_reset)
reg_en[6] = 1'b1;
else if (ir[6:4] == 3'b110 && ir[7] == 1'b0)//load i
reg_en[6] = 1'b1;
else if (ir[5:3] == 3'b110 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov to i
reg_en[6] = 1'b1;
else if (ir[5:3] == 3'b111 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov to dm
reg_en[6] = 1'b1;
else if (ir[6:4] == 3'b111 && ir[7] == 1'b0)//load dm
reg_en[6] = 1'b1;
else if (ir[2:0] == 3'b111 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov from dm (dm is source so i should be auto incremented)
reg_en[6] = 1'b1;
else
reg_en[6] = 1'b0;

//reg_en 7 dm logic
		
always@(*)
if (sync_reset)
reg_en[7] = 1'b1;
else if (ir[5:3] == 3'b111 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov to dm
reg_en[7] = 1'b1;
else if (ir[6:4] == 3'b111 && ir[7] == 1'b0)//load dm
reg_en[7] = 1'b1;
else
reg_en[7] = 1'b0;

//reg_en 8 o_reg logic

always@(*)
if (sync_reset)
reg_en[8] = 1'b1;
else if (ir[6:4] == 3'b100 && ir[7] == 1'b0)//load o_reg
reg_en[8] = 1'b1;
else if (ir[5:3] == 3'b100 && ir[7] == 1'b1 && ir[6] == 1'b0) //mov to o_reg
reg_en[8] = 1'b1;
else
reg_en[8] = 1'b0;



//i select logic
always@(*)
	if (sync_reset)
			i_sel = 1'b0;
	else if (ir[7] == 1'b0 && ir[6:4] == 3'b110) //dst is i (load instruction), enable data bus to access i
			i_sel = 1'b0;
	else if (ir[7] == 1'b1 && ir[5:3] == 3'b110 && ir[6] == 1'b0) //dst is i (mov instruction), enable data bus to access i
			i_sel = 1'b0;
	else
			i_sel = 1'b1; //else increment i with m

//x select logic
always@(*)
	if (sync_reset)
		x_sel = 1'b0;
	else
		x_sel = ir[4];
//y select logic
always@(*)
	if (sync_reset)
		y_sel = 1'b0;
	else
		y_sel = ir[3];	


//Jump logic
always@(*)
	if (sync_reset)
		jmp = 1'b0;
	else if (ir[7:4] == 4'b1110)
		jmp = 1'b1;
	else
		jmp = 1'b0;

//Jumpnz logic
always@(*)
	if (sync_reset)
		jmp_nz = 1'b0;
	else if (ir[7:4] == 4'b1111)
		jmp_nz = 1'b1;
	else
		jmp_nz = 1'b0;

endmodule










