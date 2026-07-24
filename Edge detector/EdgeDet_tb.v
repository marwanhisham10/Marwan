`timescale 1ns/1ps
module edge_det_tb();

reg clk, rst_n, sig;
wire edge_out;

edge_det dut(
    .clk(clk),
    .rst_n(rst_n),
    .sig(sig),
    .edge_out(edge_out)
);

always #5 clk = ~clk;

initial begin
    clk = 0; rst_n = 0; sig = 0;
    
    #10 rst_n = 1;
    #15 sig = 1;
    #20 sig = 0;
    
    #20 $stop;
end

endmodule