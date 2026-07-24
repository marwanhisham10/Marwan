`timescale 1ns/1ps

module fsm_tb();

    reg a, b, clk, reset;
    wire y0, y1;

    fsm_2 dut (
        .a(a),
        .b(b),
        .clk(clk),
        .reset(reset),
        .y0(y0),
        .y1(y1)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 0;
        a = 0;
        b = 0;

        #10 reset = 1; // Start in S0

        //  in S0
        #10 a = 0; b = 0;

        //  S0 -> S1
        #10 a = 1; b = 0;

        //  in S1
        #10 a = 0;

        //  S1 -> S0
        #10 a = 1;

        //  S0 -> S2
        #10 a = 1; b = 1;

        //  S2 -> S0 
        #10 a = 0; b = 0;

        #30 $stop;
    end

endmodule