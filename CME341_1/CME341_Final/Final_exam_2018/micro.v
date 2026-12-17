module micro (
	input clk, reset,
	input [3:0] i_pins,
	output [3:0] o_reg,
	output [7:0] pm_data,
	output [7:0] pc, from_PS, pm_address,
	output [7:0] ir, from_ID,
	output wire NOPC8, NOPCF, NOPD8, NOPDF,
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
//================================================================
`define Q10		//SPECIFY QUESTION HERE
//=================================================================

`ifdef PREAMBLE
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
//--------------------------------------------------------------------------------------
`elsif Q1
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ1 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.from_PS(from_PS),
	.specjmp(specjmp)
	);


instruction_decoderQ1 instruction_decoder( 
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
           .from_ID(from_ID), // conduit to testbench for exams
			  .specjmp(specjmp)
           );


computational_unitQ1 comp_unit(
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
//--------------------------------------------------------------------------------------

`elsif Q2
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ2 prog_sequencer(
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


instruction_decoderQ2 instruction_decoder( 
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


computational_unitQ2 comp_unit(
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
//--------------------------------------------------------------------------------------
`elsif Q3
//--------------------------------------------------------------------------------------
wire borrow;
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ3 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.from_PS(from_PS),
	.borrow(borrow)
	);


instruction_decoderQ3 instruction_decoder( 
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


computational_unitQ3 comp_unit(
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
	.from_CU(from_CU),
	.borrow(borrow)
	);


Data_mem data_mem(
	.clock(~clk),
	.address(i),				// i = data_mem_addr
	.data(data_bus),
	.q(dm),
	.wren(register_enables[7]));
//--------------------------------------------------------------------------------------

`elsif Q4
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ4 prog_sequencer(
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


instruction_decoderQ4 instruction_decoder( 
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


computational_unitQ4 comp_unit(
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
//--------------------------------------------------------------------------------------

`elsif Q5
//--------------------------------------------------------------------------------------
wire jsr;
wire ret;
wire [4:0] LS_nibble_irQ5;
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ5 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_irQ5), 
   .pm_addr(pm_address),
	.pc(pc),
	.from_PS(from_PS),
	.jsr(jsr),
	.ret(ret)
	);


instruction_decoderQ5 instruction_decoder( 
           .clk(clk), 
			  .sync_reset(sync_reset),
           .next_instr(pm_data),
           .jmp(jump),
           .jmp_nz(conditional_jump),
			  .jsr(jsr),
			  .ret(ret),
           .ir_nibble(LS_nibble_irQ5),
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


computational_unitQ5 comp_unit(
	.clk(clk),
	.i_pins(i_pins),
	.sync_reset(sync_reset),
	.zero_flag(zero_flag),
	.ir_nibble(LS_nibble_irQ5[3:0]),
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
//--------------------------------------------------------------------------------------

`elsif Q6
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ6 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.from_PS(from_PS),
	.NOPC8(NOPC8)
	);


instruction_decoderQ6 instruction_decoder( 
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


computational_unitQ6 comp_unit(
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
//--------------------------------------------------------------------------------------

`elsif Q7
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ7 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.from_PS(from_PS),
	.NOPC8(NOPC8),
	.NOPD8(NOPD8)
	);


instruction_decoderQ7 instruction_decoder( 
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


computational_unitQ7 comp_unit(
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
//--------------------------------------------------------------------------------------

`elsif Q8
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ8 prog_sequencer(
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


instruction_decoderQ8 instruction_decoder( 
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


computational_unitQ8 comp_unit(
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
//--------------------------------------------------------------------------------------

`elsif Q9
//--------------------------------------------------------------------------------------
wire jprc;

program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ9 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.jprc(jprc),
	.from_PS(from_PS)
	);


instruction_decoderQ9 instruction_decoder( 
           .clk(clk), 
			  .sync_reset(sync_reset),
           .next_instr(pm_data),
           .jmp(jump),
           .jmp_nz(conditional_jump),
			  .jprc(jprc),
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


computational_unitQ9 comp_unit(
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
//--------------------------------------------------------------------------------------


`elsif Q10
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ10 prog_sequencer(
   .clk(clk),
   .sync_reset(sync_reset),
   .dont_jump(zero_flag),
   .jmp(jump),
   .jmp_nz(conditional_jump),
   .jmp_addr(LS_nibble_ir), 
   .pm_addr(pm_address),
	.pc(pc),
	.NOPCF(NOPCF),
	.dm(dm),
	.i(i),
	.reg_en7(register_enables[7]),
	.from_PS(from_PS)
	);


instruction_decoderQ10 instruction_decoder( 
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


computational_unitQ10 comp_unit(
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
//--------------------------------------------------------------------------------------


`elsif Q11
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ11 prog_sequencer(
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


instruction_decoderQ11 instruction_decoder( 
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


computational_unitQ11 comp_unit(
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
	.NOPC8(NOPC8),
	.from_CU(from_CU)
	);


Data_mem data_mem(
	.clock(~clk),
	.address(i),				// i = data_mem_addr
	.data(data_bus),
	.q(dm),
	.wren(register_enables[7]));
//--------------------------------------------------------------------------------------


`elsif Q12
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ12 prog_sequencer(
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


instruction_decoderQ12 instruction_decoder( 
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
			  .o_reg(o_reg),
           .ir(ir), // ir is for purposes of debugging
           .from_ID(from_ID) // conduit to testbench for exams
           );


computational_unitQ12 comp_unit(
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
//--------------------------------------------------------------------------------------

`elsif Q13
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ13 prog_sequencer(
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


instruction_decoderQ13 instruction_decoder( 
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


computational_unitQ13 comp_unit(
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
//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------

`elsif Q14
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ14 prog_sequencer(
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


instruction_decoderQ14 instruction_decoder( 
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


computational_unitQ14 comp_unit(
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
//--------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------

`elsif Q15
//--------------------------------------------------------------------------------------
program_memory prog_mem(
	.clock(~clk),
	.address(pm_address),
	.q(pm_data));


program_sequencerQ15 prog_sequencer(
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


instruction_decoderQ15 instruction_decoder( 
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


computational_unitQ15 comp_unit(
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
//--------------------------------------------------------------------------------------

`else
    // Runs the preamble if no other question defined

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

`endif 
endmodule