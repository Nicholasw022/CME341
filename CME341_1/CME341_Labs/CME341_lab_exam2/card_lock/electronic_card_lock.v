module electronic_card_lock(input wire key_0, key_1,
input wire[15:0] entry_code_on_card, // switches sw[15:0]
input wire[1:0] card_type, // switches sw[17:16]
output reg card_read,
output reg trip_lock_for_guest);


//00 Guest card
//01 maid card
//10 guest reset card
//11 maid reset card
								 
always @* 
        if (~key_0)          // key_0 pressed (active low) -> clear card_read
            card_read = 1'b0;
        else if (~key_1)     // key_1 pressed (active low) -> set card_read
            card_read = 1'b1;
								 
reg d0;
reg [15:0] guest_LFSR;
reg [15:0] current_guest_combination;

reg d0maid;
reg [15:0] maid_LFSR;
reg [15:0] current_maid_combination;

//guest_LFSR register
//
always @ (posedge card_read)
if (card_type == 2'b10) // guest card reset
	guest_LFSR <= 16'H0; // resets the guest LFSR to zero if the card type is 0
else if (card_type == 2'b00 && guest_LFSR == 16'H0) // guest card
	guest_LFSR <= entry_code_on_card;
else if (card_type == 2'b00 && entry_code_on_card == guest_LFSR) // guest card inserted first time, generating combination for next guest
	guest_LFSR <= {guest_LFSR[14:0], guest_LFSR[1] ^ (guest_LFSR[2] ^ (guest_LFSR[4] ^ guest_LFSR[15]))};
else
guest_LFSR = guest_LFSR;			//Keep guest LFSR the same if other conditions not met


//Current Guest combination
always@(posedge card_read)
if (card_type == 2'b10 ) // Reset card
	current_guest_combination = 16'H0;
else if (card_type == 2'b00 && entry_code_on_card == guest_LFSR) // guest card inserted first time
	current_guest_combination = entry_code_on_card;
else
	current_guest_combination = current_guest_combination;
	

//maid_LFSR register
always @ (posedge card_read)
if ((card_type == 2'b11)||(card_type == 2'b10 )) // maid card reset
	maid_LFSR <= 16'H0;
else if (card_type == 2'b01 && maid_LFSR == 16'H0) // maid card reset
	maid_LFSR <= entry_code_on_card;
else if (card_type == 2'b01 && entry_code_on_card == maid_LFSR) // maid card inserted first time, generating combination for next maid
	maid_LFSR <= {maid_LFSR[14:0],d0maid};
else
maid_LFSR = maid_LFSR;

always@*
d0maid <= maid_LFSR[1] ^ maid_LFSR[2] ^ maid_LFSR[4] ^ maid_LFSR[15] ; 

//Current Maid combination
always@(posedge card_read)
if ((card_type == 2'b10) ||(card_type == 2'b11 )) // Reset card
	current_maid_combination = 16'H0;
else if (card_type == 2'b01 && entry_code_on_card == maid_LFSR) // maid card inserted first time
	current_maid_combination = entry_code_on_card;
else
	current_maid_combination = current_maid_combination;

//tripping the lock always statement	
always@*
//Guest card tripping lock
if (card_type == 2'b00 && entry_code_on_card == guest_LFSR && card_read) // new guest card inserted first time
trip_lock_for_guest = 1'b1; 
else if (card_type == 2'b00 && (entry_code_on_card == current_guest_combination) && card_read) // guest returned to the room
trip_lock_for_guest = 1'b1;
else if (card_type == 2'b00 && (guest_LFSR == 16'H0) && card_read) // guest after reset
trip_lock_for_guest = 1'b1;
//Maid card tripping lock
else if (card_type == 2'b01 && entry_code_on_card == maid_LFSR && card_read) // maid card inserted first time
trip_lock_for_guest = 1'b1; 
else if (card_type == 2'b01 && (entry_code_on_card == current_maid_combination) && card_read) // maid returned to the room
trip_lock_for_guest = 1'b1;
else if (card_type == 2'b01 && (maid_LFSR == 16'H0) && card_read) // maid after reset
trip_lock_for_guest = 1'b1;
else
trip_lock_for_guest = 1'b0;



				
				

endmodule
