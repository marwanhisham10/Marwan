`timescale 1ns/1ps
module seq_non_overlap_tb();

reg clk, rst_n, x;
wire y;

seq_non_overlap dut(
    .clk(clk),
    .rst_n(rst_n),
    .x(x),
    .y(y)
);

always #5 clk = ~clk;

initial begin
    clk = 0; rst_n = 0; x = 0;
    #10 rst_n = 1;
    
    #10 x=1; #10 x=1; #10 x=0; #10 x=1; #10 x=0; #10 x=1; 
    #10 x=1; #10 x=0; #10 x=1; #10 x=0; #10 x=1;
    
    #20 $stop;
end

endmodule