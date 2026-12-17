module program_sequencerQ4(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg instr_in_monitor,
  output reg [7:0] from_PS
);

always@*
from_PS = 8'H00;

always@(posedge clk)
pc = pm_addr;


always@*
if((pc>=8'HF0) && (pc<=8'HFF))
instr_in_monitor = 1'b1;
else
instr_in_monitor = 1'b0;

always@*
if (sync_reset == 1'd1)
	pm_addr = 8'H00;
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


