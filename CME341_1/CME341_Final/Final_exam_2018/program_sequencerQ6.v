module program_sequencerQ6(
  input wire        clk, 
  input wire        sync_reset,
  input wire        jmp,
  input wire        jmp_nz,
  input wire  [3:0] jmp_addr,
  input wire        dont_jump,
  input wire		  NOPC8,
  output reg [7:0] pm_addr,
  output reg [7:0] pc,
  output reg [7:0] from_PS,
  output reg interrupt1, interrupt2
);
reg [7:0] counter;
reg first, second, third;
reg [3:0] counted;
reg [2:0] reset_counter;
reg [7:0] return_addr;
always@*
from_PS = counter;

always@(posedge clk)
pc = pm_addr;

//Counter counter

always@(posedge clk )
if (sync_reset)
begin
counter = 8'd02;
reset_counter = 2'd0;
end
else if(counter == 8'H0 && reset_counter == 2'd0)
begin
counter = 8'd6;
reset_counter = 2'd1;
end
else if(counter == 8'H0 && reset_counter == 2'd1)
begin
counter = 8'd8;
reset_counter = 2'd2;
end
else if(counter == 8'H0 && reset_counter == 2'd2)
begin
counter = 8'd255;
reset_counter = 2'd2;
end
else
begin
counter = counter - 8'H01;
reset_counter = reset_counter;
end

always @*
if (counter == 8'H0 && reset_counter == 2'd0) 
interrupt1 = 1'b1;
else 
interrupt1 = 1'b0;

always @*
if (counter == 8'H0 && reset_counter != 2'd0) 
interrupt2 = 1'b1;
else 
interrupt2 = 1'b0;

always@*
if (sync_reset == 1'd1)
	pm_addr = 8'H00;
else if (interrupt1)
	pm_addr = 8'H71;
else if (interrupt2)
	pm_addr = 8'H82;
else if (NOPC8)
pm_addr = return_addr;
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

		
always@(posedge clk)
if (interrupt2 || interrupt1)
	return_addr = pc + 8'H01;
else
return_addr = return_addr;
	

endmodule


