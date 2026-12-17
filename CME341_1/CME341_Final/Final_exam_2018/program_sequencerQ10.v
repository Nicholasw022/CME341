module program_sequencerQ10(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  input wire NOPCF,
  input wire [3:0] i,dm,
  input wire reg_en7,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg [7:0] from_PS
);
reg [3:0] ix, dm_ix;


always@*
from_PS = 8'H00;

always@(posedge clk)
pc = pm_addr;

//ix
always@(posedge clk)
if(sync_reset)
ix = 4'H0;
else if (NOPCF)
ix = i;
else
ix = ix;

//dm_ix
always@(posedge clk)
if(sync_reset)
dm_ix = 4'H0;
else if (NOPCF || reg_en7) //if NOPC8, the loop is starting so update dmix with the most up to date value
// if reg_en7, then dm is being loaded so update dm_ix
dm_ix = dm;
else
dm_ix = dm_ix; //other wise do not update dm_ix

reg [7:0] start_addr;
reg [7:0] end_addr;
reg jmp_back;
reg in_loop;

//in loop
always@(posedge clk)
if (sync_reset)
in_loop = 1'b0;
else if (NOPCF)
in_loop = 1'b1;
else if (pc == end_addr && dm_ix > 4'H4)
in_loop = 1'b0;
else
in_loop = in_loop;

//start_addr
always @(posedge clk)
if (sync_reset)
start_addr = 8'H0;
else if (NOPCF)
start_addr = pc + 8'd1;
else
start_addr = start_addr;

//end_addr
always @*
end_addr = start_addr + 8'd4;

//jmp_back
// if we are in the loop, and at the end of the loop, and dm_ix is still <=4, then jump back
always@(posedge clk)
if (pc == end_addr && dm_ix <= 4'H4 && in_loop) 
jmp_back = 1'b1;
else
jmp_back = 1'b0;




always@*
if (sync_reset == 1'd1)
	pm_addr = 8'H00;
else if (jmp_back)
	pm_addr = start_addr;
else if (jmp)
	pm_addr = {jmp_addr, 4'H0};
else if (jmp_nz)
	if (dont_jump == 1'b0)
		pm_addr = {jmp_addr, 4'H0};
	else if (dont_jump == 1'b1 && pc < 8'HFF) // don't jump if alu_eq_0 = 1'b1;
		pm_addr = pc + 8'H01;
	else
		pm_addr = 8'H00;
else
	if (pc < 8'HFF)
		pm_addr = pc + 8'H01;
	else
		pm_addr = 8'H00;
	

endmodule


