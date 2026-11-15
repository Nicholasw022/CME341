module traffic_light_controller_b(
input wire clk_27,
input wire Debug,
input wire reset_bar,
output reg [6:0] North,
output reg [6:0] South,
output reg [6:0] East,
output reg [6:0] West,
output reg [5:0] timer,
input wire left_turn_request
);

wire clk;
reg reset; 
//---------------------------------------------------------------
reg state_1;
reg state_1_d;
reg entering_state_1;
reg staying_in_state_1;
//--------------------------------------------------------------
reg state_2;
reg state_2_d;
reg entering_state_2;
reg staying_in_state_2;
//--------------------------------------------------------------
reg state_3;
reg state_3_d;
reg entering_state_3;
reg staying_in_state_3;
//--------------------------------------------------------------
reg state_4;
reg state_4_d;
reg entering_state_4;
reg staying_in_state_4;
//--------------------------------------------------------------
reg state_4a;
reg state_4_da;
reg entering_state_4a;
reg staying_in_state_4a;
//--------------------------------------------------------------
reg state_5;
reg state_5_d;
reg entering_state_5;
reg staying_in_state_5;
//--------------------------------------------------------------
reg state_6;
reg state_6_d;
reg entering_state_6;
reg staying_in_state_6;
//--------------------------------------------------------------

always@*
reset = ~reset_bar;

//Determining timer number and decrementing the timer
always @(posedge clk or posedge reset) 
    if (reset == 1'b1)
        timer <= 6'd60; // time for state 1
    else if (entering_state_1 == 1'b1)
        timer <= 6'd60; // time for state 1
    else if (entering_state_2 == 1'b1)
        timer <= 6'd6;  // time for state 2
    else if (entering_state_3 == 1'b1)
        timer <= 6'd2;  // time for state 3
	 else if (entering_state_4a == 1'b1)
        timer <= 6'd20;  // time for state 4
    else if (entering_state_4 == 1'b1)
        timer <= 6'd60;  // time for state 4
    else if (entering_state_5 == 1'b1)
        timer <= 6'd6;  // time for state 5
    else if (entering_state_6 == 1'b1)
        timer <= 6'd2;  // time for state 6
    else if (timer == 6'd1)
        timer <= timer; // never decrement below 1
    else
        timer <= timer - 6'd1;

//----------------------------------------------------------------------------------------
//State 1 determination
//----------------------------------------------------------------------------------------

// make the state 1 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_1 <= 1'b1;   // Note: usually 1'b1 if state_1 is your initial reset state
    else
        state_1 <= state_1_d;


// logic for entering state 1
always @*
    if ((state_6 == 1'b1) && (timer == 6'd1)) 
        entering_state_1 = 1'b1;
    else
        entering_state_1 = 1'b0;


// logic for staying in state 1
always @*
    if ((state_1 == 1'b1) && (timer != 6'd1))
        staying_in_state_1 = 1'b1;
    else
        staying_in_state_1 = 1'b0;


// make the d-input for state_1 flip-flop
always @*
    if (entering_state_1 == 1'b1)
        // enter state 1 on next posedge clk
        state_1_d = 1'b1;
    else if (staying_in_state_1 == 1'b1)
        // stay in state 1 on next posedge clk
        state_1_d = 1'b1;
    else
        // not in state 1 on next posedge clk
        state_1_d = 1'b0;
		  
		  
//----------------------------------------------------------------------------------------
//State 2 determination
//----------------------------------------------------------------------------------------
		  
		  
// make the state 2 flip flop
always @(posedge clk or negedge reset_bar) 
    if (reset_bar == 1'b0) // keys are active low
        state_2 <= 1'b0;
    else
        state_2 <= state_2_d;

		  
// logic for entering state 2
always @* 
    if ((state_1 == 1'b1) && (timer == 6'd1))
        entering_state_2 = 1'b1;
    else
        entering_state_2 = 1'b0;


// logic for staying in state 2
always @* 
    if ((state_2 == 1'b1) && (timer != 6'd1))
        staying_in_state_2 = 1'b1;
    else
        staying_in_state_2 = 1'b0;


// make the d-input for state_2 flip-flop
always @* 
    if (entering_state_2 == 1'b1)
        // enter state 2 on next posedge clk
        state_2_d = 1'b1;
    else if (staying_in_state_2 == 1'b1)
        // stay in state 2 on next posedge clk
        state_2_d = 1'b1;
    else
        // not in state 2 on next posedge clk
        state_2_d = 1'b0;


		  
//----------------------------------------------------------------------------------------
//State 3 determination
//----------------------------------------------------------------------------------------
		  
		  

// make the state 3 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_3 <= 1'b0;
    else
        state_3 <= state_3_d;


// logic for entering state 3
always @*
    if ((state_2 == 1'b1) && (timer == 6'd1))
        entering_state_3 = 1'b1;
    else
        entering_state_3 = 1'b0;


// logic for staying in state 3
always @*
    if ((state_3 == 1'b1) && (timer != 6'd1))
        staying_in_state_3 = 1'b1;
    else
        staying_in_state_3 = 1'b0;


// make the d-input for state_3 flip-flop
always @*
    if (entering_state_3 == 1'b1)
        // enter state 3 on next posedge clk
        state_3_d = 1'b1;
    else if (staying_in_state_3 == 1'b1)
        // stay in state 3 on next posedge clk
        state_3_d = 1'b1;
    else
        // not in state 3 on next posedge clk
        state_3_d = 1'b0;



//----------------------------------------------------------------------------------------
//State 4a determination
//----------------------------------------------------------------------------------------

// make the state 4 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_4a <= 1'b0;
    else
        state_4a <= state_4_da;


// logic for entering state 4
always @*
    if ((state_3 == 1'b1) && (timer == 6'd1) && (left_turn_request == 6'd0))
        entering_state_4a = 1'b1;
    else
        entering_state_4a = 1'b0;


// logic for staying in state 4
always @*
    if ((state_4a == 1'b1) && (timer != 6'd1))
        staying_in_state_4a = 1'b1;
    else
        staying_in_state_4a = 1'b0;


// make the d-input for state_4 flip-flop
always @*
    if (entering_state_4a == 1'b1)
        // enter state 4a on next posedge clk
        state_4_da = 1'b1;
    else if (staying_in_state_4a == 1'b1)
        // stay in state 4a on next posedge clk
        state_4_da = 1'b1;
    else
        // not in state 4a on next posedge clk
        state_4_da = 1'b0;
		  		  

//----------------------------------------------------------------------------------------
//State 4 determination
//----------------------------------------------------------------------------------------

// make the state 4 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_4 <= 1'b0;
    else
        state_4 <= state_4_d;


// logic for entering state 4
always @*
    if (((state_3 == 1'b1) && (timer == 6'd1) && (left_turn_request == 6'd1)) || ((state_4a == 1'b1) && (timer == 6'd1)))
        entering_state_4 = 1'b1;
    else
        entering_state_4 = 1'b0;


// logic for staying in state 4
always @*
    if ((state_4 == 1'b1) && (timer != 6'd1))
        staying_in_state_4 = 1'b1;
    else
        staying_in_state_4 = 1'b0;


// make the d-input for state_4 flip-flop
always @*
    if (entering_state_4 == 1'b1)
        // enter state 4 on next posedge clk
        state_4_d = 1'b1;
    else if (staying_in_state_4 == 1'b1)
        // stay in state 4 on next posedge clk
        state_4_d = 1'b1;
    else
        // not in state 4 on next posedge clk
        state_4_d = 1'b0;

//----------------------------------------------------------------------------------------
//State 5 determination
//----------------------------------------------------------------------------------------

// make the state 5 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_5 <= 1'b0;
    else
        state_5 <= state_5_d;


// logic for entering state 5
always @*
    if ((state_4 == 1'b1) && (timer == 6'd1))
        entering_state_5 = 1'b1;
    else
        entering_state_5 = 1'b0;


// logic for staying in state 5
always @*
    if ((state_5 == 1'b1) && (timer != 6'd1))
        staying_in_state_5 = 1'b1;
    else
        staying_in_state_5 = 1'b0;


// make the d-input for state_5 flip-flop
always @*
    if (entering_state_5 == 1'b1)
        // enter state 5 on next posedge clk
        state_5_d = 1'b1;
    else if (staying_in_state_5 == 1'b1)
        // stay in state 5 on next posedge clk
        state_5_d = 1'b1;
    else
        // not in state 5 on next posedge clk
        state_5_d = 1'b0;


//----------------------------------------------------------------------------------------
//State 6 determination
//----------------------------------------------------------------------------------------

// make the state 6 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_6 <= 1'b0;
    else
        state_6 <= state_6_d;


// logic for entering state 6
always @*
    if ((state_5 == 1'b1) && (timer == 6'd1))
        entering_state_6 = 1'b1;
    else
        entering_state_6 = 1'b0;


// logic for staying in state 6
always @*
    if ((state_6 == 1'b1) && (timer != 6'd1))
        staying_in_state_6 = 1'b1;
    else
        staying_in_state_6 = 1'b0;


// make the d-input for state_6 flip-flop
always @*
    if (entering_state_6 == 1'b1)
        // enter state 6 on next posedge clk
        state_6_d = 1'b1;
    else if (staying_in_state_6 == 1'b1)
        // stay in state 6 on next posedge clk
        state_6_d = 1'b1;
    else
        // not in state 6 on next posedge clk
        state_6_d = 1'b0;


//----------------------------------------------------------------------------------------
//Lights
//----------------------------------------------------------------------------------------

always@*
if (state_1) 
begin
North = ~(7'b0000001);
South = ~7'b0000001;
West = ~7'b0001000;
East = ~7'b0001000;
end
else if (state_2)
begin
North = ~7'b0000001;
South = ~7'b0000001;
West = ~7'b1000000;
East = ~7'b1000000;
end
else if (state_3)
begin
North = ~7'b0000001;
South = ~7'b0000001;
West = ~7'b0000001;
East = ~7'b0000001;
end
else if (state_4a)
begin
North = ~7'b0000001;
South = ~7'b1110000;
West = ~7'b0000001;
East = ~7'b0000001;
end
else if (state_4)
begin
North = ~7'b0001000;
South = ~7'b0001000;
West = ~7'b0000001;
East = ~7'b0000001;
end
else if (state_5)
begin
North = ~7'b1000000;
South = ~7'b1000000;
West = ~7'b0000001;
East = ~7'b0000001;
end
else if (state_6)
begin
North = ~7'b0000001;
South = ~7'b0000001;
West = ~7'b0000001;
East = ~7'b0000001;
end
else
begin
North = ~7'b0000001;
South = ~7'b0000001;
West = ~7'b0000001;
East = ~7'b0000001;
end
				


Clockto1Hz Clockto1Hz(
    .clk_27 (clk_27),   // 27 MHz input clock
    .Debug  (Debug),    // 1 = 10 Hz output, 0 = 1 Hz output
	 .reset (reset),
    .clk    (clk)  // output clock wire
);

endmodule