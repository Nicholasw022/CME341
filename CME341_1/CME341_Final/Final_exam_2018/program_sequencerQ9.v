module program_sequencerQ9(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg [7:0] from_PS,
  input wire jprc
);
reg [7:0] next_addr;
always@*
from_PS = 8'H00;

always@(posedge clk)
pc = pm_addr;


always@*
if (sync_reset == 1'd1)
	pm_addr = 8'H00;
else if (jprc)
begin
case(jmp_addr)
4'b0000: next_addr = pc + 8'd2;
4'b0001: next_addr = pc + 8'd3;
4'b0010: next_addr = pc + 8'd4;
4'b0011: next_addr = pc + 8'd5;
4'b0100: next_addr = pc + 8'd6;
4'b0101: next_addr = pc + 8'd7;
4'b0110: next_addr = pc + 8'd8;
4'b0111: next_addr = pc + 8'd9;
4'b1000: next_addr = pc - 8'd10;
4'b1001: next_addr = pc - 8'd9;
4'b1010: next_addr = pc - 8'd8;
4'b1011: next_addr = pc - 8'd7;
4'b1100: next_addr = pc - 8'd6;
4'b1101: next_addr = pc - 8'd5;
4'b1110: next_addr = pc - 8'd4;
4'b1111: next_addr = pc - 8'd3;
default: next_addr = 8'd142;
endcase
pm_addr = next_addr;
end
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


