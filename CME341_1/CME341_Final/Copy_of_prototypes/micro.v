module micro (
	input clk, reset,
	input [3:0] i_pins,
	output [3:0] o_reg,
	output [7:0] pm_data,
	output [7:0] pc, from_PS, pm_address,
	output [7:0] ir, from_ID,
	output NOPC8, NOPCF, NOPD8, NOPDF,
	output [8:0] register_enables,
	output [7:0] from_CU,
	output [3:0] x0, x1, y0, y1, r, m, i,
	output zero_flag,
	output wire [3:0] source_register_select
	);

//wire [8:0] register_enables;				// made outputs for final exam
//wire [7:0] pm_data, pm_address; 	// made outputs for final exam
wire jump, conditional_jump, x_mux_select, y_mux_select, i_mux_select;
wire [3:0] LS_nibble_ir, data_bus, dm;		// made data_mem_addr = i; made output
reg sync_reset;

always @ (posedge clk)
sync_reset = reset;

program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencer prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.from_PS(from_PS)
	);


instruction_decoder instruction_decoder( 
           .clk(clk), 
			  .sync_reset(sync_reset),
           .next_instr(pm_data),
           .jmp(jump),
           .jmp_nz(conditional_jump),
           .ir_nibble(LS_nibble_ir),
           .i_sel(i_mux_select),
           .y_sel(y_mux_select),
           .x_sel(x_mux_select),
           .source_sel(source_register_select),
           .reg_en(register_enables),
			  .NOPC8(NOPC8), 
			  .NOPCF(NOPCF), 
			  .NOPD8(NOPD8), 
			  .NOPDF(NOPDF),
           .ir(ir), // ir is for purposes of debugging
           .from_ID(from_ID) // conduit to testbench for exams
           );


computational_unit comp_unit(
	.clk(clk),
	.i_pins(i_pins),
	.sync_reset(sync_reset),
	.zero_flag(zero_flag),
	.ir_nibble(LS_nibble_ir),
	.i_sel(i_mux_select),
	.y_sel(y_mux_select),
	.x_sel(x_mux_select),
	.source_sel(source_register_select),
	.reg_en(register_enables),
	.i(i),						// i = data_mem_addr
	.data_bus(data_bus),
	.dm(dm),
	.o_reg(o_reg),
	.x0(x0),
	.x1(x1),
	.y0(y0),
	.y1(y1),
	.r(r),
	.m(m),
	.from_CU(from_CU)
	);


Data_mem data_mem(
	.clock(~clk),
	.address(i),				// i = data_mem_addr
	.data(data_bus),
	.q(dm),
	.wren(register_enables[7]));


	
endmodule