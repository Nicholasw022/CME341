module program_sequencerQ5(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  input wire		  NOPDF,
  input wire 		 interrupt,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg [7:0] from_PS
);

always@*
from_PS = 8'H00;

always@(posedge clk)
pc = pm_addr;

reg disable_interrupt;

always@(posedge clk)
if (sync_reset)
disable_interrupt <= 1'b0;
else if (interrupt)
disable_interrupt <= 1'b1;
else if (NOPDF)
disable_interrupt <= 1'b0;
else
disable_interrupt <= disable_interrupt;

reg [7:0] jmp_back_addr;
reg jmp_ISR;

always@(posedge clk)
if(sync_reset)
jmp_back_addr<= 8'H0;
else if (interrupt && (disable_interrupt == 1'b0))
if(jmp)
jmp_back_addr <= {jmp_addr, 4'H0};
else
jmp_back_addr <= pc + 8'H01;
else
jmp_back_addr <= jmp_back_addr;


always@*
if(sync_reset)
jmp_ISR <= 1'b0;
else if (interrupt && (disable_interrupt == 1'b0))
jmp_ISR <= 1'b1;
else 
jmp_ISR <= 1'b0;


always@*
if (sync_reset == 1'd1)
	pm_addr <= 8'H00;
else if (jmp_ISR)
	pm_addr <= 8'HF0;
else if (NOPDF)
	pm_addr <= jmp_back_addr;
else if (jmp)
	pm_addr <= {jmp_addr, 4'H0};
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


