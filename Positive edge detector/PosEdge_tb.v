`timescale 1ns/1ps
module pos_edge_tb();

reg clk, rst_n, sig;
wire pe;

pos_edge dut(
    .clk(clk),
    .rst_n(rst_n),
    .sig(sig),
    .pe(pe)
);

always #5 clk = ~clk;

initial begin
    clk = 0; rst_n = 0; sig = 0;
    
    #10 rst_n = 1;
    #15 sig = 1;
    #20 sig = 0;
    #20 sig = 1;
    
    #10 $stop;
end

endmodule