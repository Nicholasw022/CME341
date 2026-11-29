module traffic_controller_pedestrian(
input wire clk_27,
input wire Debug,
input wire reset_bar,
input wire left_turn_request,
input wire [1:0] walk_request,
input wire emergency_request, //active low
    output wire       northbound_green,
    output wire       southbound_green,
    output wire       eastbound_green,
    output wire       westbound_green,
    output wire       northbound_amber,
    output wire       southbound_amber,
    output wire       eastbound_amber,
    output wire       westbound_amber,
    output wire       northbound_red,
    output wire       southbound_red,
    output wire       eastbound_red,
    output wire       westbound_red,
    output wire [1:0] southbound_arrow,
    output wire [5:0] westbound_walk_light,
    output wire [5:0] eastbound_walk_light,
    output wire [5:0] southbound_walk_light,
    output wire [5:0] northbound_walk_light,
	 output reg emergency_beacon
);


reg [6:0] North;
reg [6:0] NorthBndWalk;
reg [6:0] South;
reg [6:0] SouthBndWalk;
reg [6:0] East;
reg [6:0] EastBndWalk;
reg [6:0] West;
reg [6:0] WestBndWalk;
reg [5:0] timer;
wire clk;
reg reset; 
reg walk_request_store;
reg emergency_request_store;
//---------------------------------------------------------------
reg state_1w;
reg state_1_dw;
reg entering_state_1w;
reg staying_in_state_1w;
//---------------------------------------------------------------
reg state_1fd;
reg state_1_dfd;
reg entering_state_1fd;
reg staying_in_state_1fd;
//---------------------------------------------------------------
reg state_1d;
reg state_1_dd;
reg entering_state_1d;
reg staying_in_state_1d;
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
reg state_4w;
reg state_4_dw;
reg entering_state_4w;
reg staying_in_state_4w;
//--------------------------------------------------------------
reg state_4fd;
reg state_4_dfd;
reg entering_state_4fd;
reg staying_in_state_4fd;
//--------------------------------------------------------------
reg state_4d;
reg state_4_dd;
reg entering_state_4d;
reg staying_in_state_4d;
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
reg state_emg;
reg state_emg_d;
reg entering_state_emg;
reg staying_in_state_emg;
//--------------------------------------------------------------
always@*
reset = ~reset_bar;

//Determining timer number and decrementing the timer
always @(posedge clk or posedge reset) 
    if (reset == 1'b1)
        timer <= 6'd60; // time for state 1
    else if (entering_state_1 == 1'b1)
        timer <= 6'd60; // time for state 1
    else if (entering_state_1w == 1'b1)
        timer <= 6'd10; // time for state 1w
    else if (entering_state_1fd == 1'b1)
        timer <= 6'd20; // time for state 1fd
    else if (entering_state_1d == 1'b1)
        timer <= 6'd30; // time for state 1d
    else if (entering_state_2 == 1'b1)
        timer <= 6'd6;  // time for state 2
    else if (entering_state_3 == 1'b1)
        timer <= 6'd2;  // time for state 3
	 else if (entering_state_4a == 1'b1)
        timer <= 6'd20;  // time for state 4a
	 else if (entering_state_4w == 1'b1)
        timer <= 6'd10;  // time for state 4w
	 else if (entering_state_4fd == 1'b1)
        timer <= 6'd20;  // time for state 4fd
	 else if (entering_state_4d == 1'b1)
        timer <= 6'd30;  // time for state 4d
    else if (entering_state_4 == 1'b1)
        timer <= 6'd60;  // time for state 4
    else if (entering_state_5 == 1'b1)
        timer <= 6'd6;  // time for state 5
    else if (entering_state_6 == 1'b1)
        timer <= 6'd2;  // time for state 6
	 else if (entering_state_emg == 1'b1)
        timer <= 6'd15;  // time for state 6
    else if (timer == 6'd1)
        timer <= timer; // never decrement below 1
    else
        timer <= timer - 6'd1;

		  
//storing the walk request upon a walk request being sent
always@(posedge clk or negedge walk_request[1] or negedge walk_request[0] or negedge reset_bar)
if (reset_bar == 1'b0) 
walk_request_store <= 1'b1;
else if (walk_request[0] == 1'b0)
walk_request_store <= 1'b0;
else if (walk_request[1] == 1'b0)
walk_request_store <= 1'b0;
else if (entering_state_1w == 1'b1 || entering_state_4w == 1'b1)
walk_request_store <= 1'b1;
else
walk_request_store <= walk_request_store;

//storing the walk request upon a walk request being sent
always@(posedge clk or negedge emergency_request or negedge reset_bar)
if (reset_bar == 1'b0) 
emergency_request_store <= 1'b1;
else if (emergency_request == 1'b0)
emergency_request_store <= 1'b0;
else if (entering_state_emg == 1'b1 )
emergency_request_store <= 1'b1;
else
emergency_request_store <= emergency_request_store;
//----------------------------------------------------------------------------------------
//State 1w determination
//----------------------------------------------------------------------------------------

// make the state 1w flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_1w <= 1'b0;  
    else
        state_1w <= state_1_dw;


// logic for entering state 1w
always @*
    if ((state_6 == 1'b1) && (timer == 6'd1) && (walk_request_store == 1'b0) && (emergency_request_store == 1'b1)) // skipped if no walk request and not in state 6
         entering_state_1w = 1'b1;
    else
        entering_state_1w = 1'b0;


// logic for staying in state 1w
always @*
    if ((state_1w == 1'b1) && (timer != 6'd1))
        staying_in_state_1w = 1'b1;
    else
        staying_in_state_1w = 1'b0;


// make the d-input for state_1w flip-flop
always @*
    if (entering_state_1w == 1'b1)
        // enter state 1w on next posedge clk
        state_1_dw = 1'b1;
    else if (staying_in_state_1w == 1'b1)
        // stay in state 1w on next posedge clk
        state_1_dw = 1'b1;
    else
        // not in state 1w on next posedge clk
        state_1_dw = 1'b0;
		  
		
	

//----------------------------------------------------------------------------------------
//State 1fd determination
//----------------------------------------------------------------------------------------

// make the state 1fd flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_1fd <= 1'b0;
    else
        state_1fd <= state_1_dfd;


// logic for entering state 1fd
always @*
    if ((state_1w == 1'b1) && (timer == 6'd1) && (emergency_request_store == 1'b1)) 
        entering_state_1fd = 1'b1;
    else
        entering_state_1fd = 1'b0;


// logic for staying in state 1fd
always @*
    if ((state_1fd == 1'b1) && (timer != 6'd1))
        staying_in_state_1fd = 1'b1;
    else
        staying_in_state_1fd = 1'b0;


// make the d-input for state_1fd flip-flop
always @*
    if (entering_state_1fd == 1'b1)
        // enter state 1 on next posedge clk
        state_1_dfd = 1'b1;
    else if (staying_in_state_1fd == 1'b1)
        // stay in state 1 on next posedge clk
        state_1_dfd = 1'b1;
    else
        // not in state 1 on next posedge clk
        state_1_dfd = 1'b0;
		  
		  
//----------------------------------------------------------------------------------------
//State 1d determination
//----------------------------------------------------------------------------------------

// make the state 1 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_1d <= 1'b0;   // Note: usually 1'b1 if state_1 is your initial reset state
    else
        state_1d <= state_1_dd;


// logic for entering state 1
always @*
    if ((state_1fd == 1'b1) && (timer == 6'd1) && (emergency_request_store == 1'b1)) 
        entering_state_1d = 1'b1;
    else
        entering_state_1d = 1'b0;


// logic for staying in state 1
always @*
    if ((state_1d == 1'b1) && (timer != 6'd1))
        staying_in_state_1d = 1'b1;
    else
        staying_in_state_1d = 1'b0;


// make the d-input for state_1 flip-flop
always @*
    if (entering_state_1d == 1'b1)
        // enter state 1 on next posedge clk
        state_1_dd = 1'b1;
    else if (staying_in_state_1d == 1'b1)
        // stay in state 1 on next posedge clk
        state_1_dd = 1'b1;
    else
        // not in state 1 on next posedge clk
        state_1_dd = 1'b0;
		  
		  
//----------------------------------------------------------------------------------------
//State 1 determination
//----------------------------------------------------------------------------------------

// make the state 1 flip flop
always @(posedge clk or negedge reset_bar or negedge state_emg)
    if (reset_bar == 1'b0) // keys are active low
        state_1 <= 1'b1;   // Note: usually 1'b1 if state_1 is your initial reset state
    else if (state_emg == 1'b0)
			state_1 <= 1'b1;   // Note: usually 1'b1 if state_1 is your initial reset state
	 else
        state_1 <= state_1_d;


// logic for entering state 1
always @*
    if ((state_6 == 1'b1) && (timer == 6'd1) && (walk_request_store == 1'b1) && (emergency_request_store == 1'b1)) // does not go here if the is a walk request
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
    if (((state_1 == 1'b1) && (timer == 6'd1)) || ((state_1d == 1'b1) && (timer == 6'd1)))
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

// make the state 4a flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_4a <= 1'b0;
    else
        state_4a <= state_4_da;


// logic for entering state 4a
always @*
    if ((state_3 == 1'b1) && (timer == 6'd1) && (left_turn_request == 1'd0) && (emergency_request_store == 1'b1))
        entering_state_4a = 1'b1;
    else
        entering_state_4a = 1'b0;


// logic for staying in state 4a
always @*
    if ((state_4a == 1'b1) && (timer != 6'd1))
        staying_in_state_4a = 1'b1;
    else
        staying_in_state_4a = 1'b0;


// make the d-input for state_4a flip-flop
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
//State 4w determination
//----------------------------------------------------------------------------------------

// make the state 4w flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_4w <= 1'b0;
    else
        state_4w <= state_4_dw;


// logic for entering state 4w
always @*
    if (((state_3 == 1'b1) && (timer == 6'd1) && (left_turn_request == 1'd1) && (emergency_request_store == 1'b1) && walk_request_store == 1'b0 ) || ((state_4a == 1'b1) && (timer == 6'd1) && (walk_request_store == 1'b0)&& (emergency_request_store == 1'b1) ) )
		  entering_state_4w = 1'b1;
    else
        entering_state_4w = 1'b0;


// logic for staying in state 4w
always @*
    if ((state_4w == 1'b1) && (timer != 6'd1))
        staying_in_state_4w = 1'b1;
    else
        staying_in_state_4w = 1'b0;


// make the d-input for state_4w flip-flop
always @*
    if (entering_state_4w == 1'b1)
        // enter state 4w on next posedge clk
        state_4_dw = 1'b1;
    else if (staying_in_state_4w == 1'b1)
        // stay in state 4w on next posedge clk
        state_4_dw = 1'b1;
    else
        // not in state 4w on next posedge clk
        state_4_dw = 1'b0;
		  
//----------------------------------------------------------------------------------------
//State 4fd determination
//----------------------------------------------------------------------------------------

// make the state 4fd flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_4fd <= 1'b0;
    else
        state_4fd <= state_4_dfd;


// logic for entering state 4fd
always @*
    if ((state_4w == 1'b1) && (timer == 6'd1) || (emergency_request_store == 1'b1) && (state_4 == 1'b1) && (timer == 6'd1))
        entering_state_4fd = 1'b1;
    else
        entering_state_4fd = 1'b0;


// logic for staying in state 4
always @*
    if ((state_4fd == 1'b1) && (timer != 6'd1))
        staying_in_state_4fd = 1'b1;
    else
        staying_in_state_4fd = 1'b0;


// make the d-input for state_4 flip-flop
always @*
    if (entering_state_4fd == 1'b1)
        // enter state 4 on next posedge clk
        state_4_dfd = 1'b1;
    else if (staying_in_state_4fd == 1'b1)
        // stay in state 4 on next posedge clk
        state_4_dfd = 1'b1;
    else
        // not in state 4 on next posedge clk
        state_4_dfd = 1'b0;
				  
				  
				  
//----------------------------------------------------------------------------------------
//State 4d determination
//----------------------------------------------------------------------------------------

// make the state 4d flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_4d <= 1'b0;
    else
        state_4d <= state_4_dd;


// logic for entering state 4d
always @*
    if ((state_4fd == 1'b1) && (timer == 6'd1))
        entering_state_4d = 1'b1;
    else
        entering_state_4d = 1'b0;


// logic for staying in state 4
always @*
    if ((state_4d == 1'b1) && (timer != 6'd1))
        staying_in_state_4d = 1'b1;
    else
        staying_in_state_4d = 1'b0;


// make the d-input for state_4 flip-flop
always @*
    if (entering_state_4d == 1'b1)
        // enter state 4 on next posedge clk
        state_4_dd = 1'b1;
    else if (staying_in_state_4d == 1'b1)
        // stay in state 4 on next posedge clk
        state_4_dd = 1'b1;
    else
        // not in state 4 on next posedge clk
        state_4_dd = 1'b0;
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
    if (((state_3 == 1'b1) && (timer == 6'd1) && (left_turn_request == 1'd1) && (emergency_request_store == 1'b1) && (walk_request_store == 1'b1)) || ((state_4a == 1'b1) && (timer == 6'd1) && (emergency_request_store == 1'b1) && (walk_request_store == 1'b1)) )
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
    if (((state_4 == 1'b1) && (timer == 6'd1) ) || ((state_4d == 1'b1) && (timer == 6'd1)))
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
    if ((state_5 == 1'b1) && (timer == 6'd1) || ((state_4a == 1'b1) && (timer == 6'd1) && (emergency_request_store == 1'b0)))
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
//State Emergency Determination
//----------------------------------------------------------------------------------------

// make the state 6 flip flop
always @(posedge clk or negedge reset_bar)
    if (reset_bar == 1'b0) // keys are active low
        state_emg <= 1'b0;
    else
        state_emg <= state_emg_d;


// logic for entering state 6
always @*
    if ((state_6 == 1'b1) && (timer == 6'd1) && (emergency_request_store == 1'b0) || (state_3 == 1'b1) && (timer == 6'd1) && (emergency_request_store == 1'b0))
        entering_state_emg = 1'b1;
    else
        entering_state_emg = 1'b0;


// logic for staying in state emg
always @*
    if ((state_emg == 1'b1) && (timer != 6'd1) || (state_emg == 1'b1) && (emergency_request == 1'b0))
        staying_in_state_emg = 1'b1;
    else
        staying_in_state_emg = 1'b0;


// make the d-input for state_6 flip-flop
always @*
    if (entering_state_emg == 1'b1)
        // enter state 6 on next posedge clk
        state_emg_d = 1'b1;
    else if (staying_in_state_emg == 1'b1)
        // stay in state 6 on next posedge clk
        state_emg_d = 1'b1;
    else
        // not in state 6 on next posedge clk
        state_emg_d = 1'b0;

		  
		  
		  
//----------------------------------------------------------------------------------------
//Lights
//----------------------------------------------------------------------------------------

wire [6:0] dontwalk;
wire [6:0] walk;
wire [6:0] flashdontwalk;
wire [6:0] red;
wire [6:0] amber;
wire [6:0] green;

assign dontwalk = ~7'b1011110;
assign walk = ~7'b0100000;
assign red = ~7'b0000001;
assign amber = ~7'b1000000;
assign green = ~7'b0001000;
assign flashdontwalk = ~(7'b1011110 & {clk,clk,clk,clk,clk,clk,clk});


always@*
if (state_1w) 
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = green;
WestBndWalk = walk;
East = green;
EastBndWalk = walk;
emergency_beacon = 1'b1;
end

else if (state_1fd) 
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = green;
WestBndWalk = flashdontwalk;
East = green;
EastBndWalk = flashdontwalk;
emergency_beacon = 1'b1;
end

else if (state_1d) 
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = green;
WestBndWalk = dontwalk;
East = green;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end

else if (state_1) 
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = green;
WestBndWalk = dontwalk;
East = green;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end
else if (state_2)
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = amber;
WestBndWalk = dontwalk;
East = amber;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end
else if (state_3)
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end
else if (state_4a)
begin
North = red;
NorthBndWalk = dontwalk;
South = ~7'b1000110;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end

else if (state_4w) 
begin
North = green;
NorthBndWalk = walk;
South = green;
SouthBndWalk = walk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end

else if (state_4fd) 
begin
North = green;
NorthBndWalk = flashdontwalk;
South = green;
SouthBndWalk = flashdontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end

else if (state_4d) 
begin
North = green;
NorthBndWalk = dontwalk;
South = green;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end

else if (state_4)
begin
North = green;
NorthBndWalk = dontwalk;
South = green;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end
else if (state_5)
begin
North = amber;
NorthBndWalk = dontwalk;
South = amber;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end
else if (state_6)
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end
else if (state_emg)
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = ~clk;
end
else
begin
North = red;
NorthBndWalk = dontwalk;
South = red;
SouthBndWalk = dontwalk;
West = red;
WestBndWalk = dontwalk;
East = red;
EastBndWalk = dontwalk;
emergency_beacon = 1'b1;
end


// Traffic light segments: [0] = Red, [6] = Amber, [3] = Green, [2:1] = Southbound Arrow
assign northbound_red   = North[0];
assign southbound_red   = South[0];
assign eastbound_red    = East[0];
assign westbound_red    = West[0];

assign northbound_amber = North[6];
assign southbound_amber = South[6];
assign eastbound_amber  = East[6];
assign westbound_amber  = West[6];

assign northbound_green = North[3];
assign southbound_green = South[3];
assign eastbound_green  = East[3];
assign westbound_green  = West[3];

assign southbound_arrow = South[2:1];

// Pedestrian walk/don't-walk segments: {segment[5], segment[6], segment[4:1]}
assign westbound_walk_light  = {WestBndWalk[5],  WestBndWalk[6],  WestBndWalk[4:1]};
assign eastbound_walk_light  = {EastBndWalk[5],  EastBndWalk[6],  EastBndWalk[4:1]};
assign southbound_walk_light = {SouthBndWalk[5], SouthBndWalk[6], SouthBndWalk[4:1]};
assign northbound_walk_light = {NorthBndWalk[5], NorthBndWalk[6], NorthBndWalk[4:1]};			


Clockto1Hz Clockto1Hz(
    .clk_27 (clk_27),   // 27 MHz input clock
    .Debug  (Debug),    // 1 = 10 Hz output, 0 = 1 Hz output
	 .reset (reset),
    .clk    (clk)  // output clock wire
);

endmodule
