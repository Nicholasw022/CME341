module Clockto1Hz (
    input  wire clk_27,
    input  wire Debug,
    input  wire reset,
    output reg  clk
);

    reg [23:0] counter_clock_27, clock_constant;

    always @* begin
        if (Debug == 1'b1)
            clock_constant = 24'd1350000;
        else
            clock_constant = 24'd13500000;
    end

    // Master clock divider to produce clk
    always @(posedge clk_27) begin
        if (reset == 1'b1)
            counter_clock_27 <= 24'd1;
        else if (counter_clock_27 == 24'd1)
            counter_clock_27 <= clock_constant;
        else
            counter_clock_27 <= counter_clock_27 - 24'd1;
    end

    always @(posedge clk_27) begin
        if (reset == 1'b1) //reset is 0 when key unpressed
            clk <= 1'b1;
        else if (counter_clock_27 == 24'd1)
            clk <= ~clk;
        else
            clk <= clk;
    end

endmodule