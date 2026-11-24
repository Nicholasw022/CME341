module program_sequencer(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  input wire        special_jmp,
  input wire [7:0] spec_jmp_addr,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg [7:0] from_PS
);

always@*
from_PS = 8'H00;

always@(posedge clk)
pc = pm_addr;


always@*
if (sync_reset == 1'd1)
	pm_addr = 8'H00;
else if (special_jmp)
	pm_addr = spec_jmp_addr;
else if (jmp)
	pm_addr = {jmp_addr, 4'H0};
else if (jmp_nz)
	if (dont_jump == 1'b0)
		pm_addr = {jmp_addr, 4'H0};
	else if (dont_jump == 1'b1 && pc < 8'HFF)
		pm_addr = pc + 8'H01;
	else
		pm_addr = 8'H00;
else
	if (pc < 8'HFF)
		pm_addr = pc + 8'H01;
	else
		pm_addr = 8'H00;
	

endmodule


