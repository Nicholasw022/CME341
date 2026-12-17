module program_sequencerQ6(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg [7:0] from_PS,
  input wire [3:0] x0, x1, y0, y1, m, i
);

always@*
from_PS = 8'H00;

always@(posedge clk)
pc = pm_addr;


always@*
if (sync_reset == 1'd1)
	pm_addr = 8'H00;
else if (jmp)
	pm_addr = {jmp_addr, 4'H0};
else if (jmp_nz)
	if(jmp_addr[2:0] == 3'H4)
		pm_addr = 8'HF0;
	else if(jmp_addr[3] == 1'b0)
		case (jmp_addr[2:0])
          3'h0:    pm_addr = {x0, 4'h0};
          3'h1:    pm_addr = {x1, 4'h0};
          3'h2:    pm_addr = {y0, 4'h0};
          3'h3:    pm_addr = {y1, 4'h0};
          3'h5:    pm_addr = {m,  4'h0};
          3'h6:    pm_addr = {i,  4'h0};
          default: pm_addr = pc + 8'H01; 
			 endcase
	else if(jmp_addr[3] == 1'b1 && dont_jump == 1'b0)
			case (jmp_addr[2:0])
          3'h0:    pm_addr = {x0, 4'h0};
          3'h1:    pm_addr = {x1, 4'h0};
          3'h2:    pm_addr = {y0, 4'h0};
          3'h3:    pm_addr = {y1, 4'h0};
          3'h5:    pm_addr = {m,  4'h0};
          3'h6:    pm_addr = {i,  4'h0};
          default: pm_addr = pc + 8'H01; 
			endcase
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


