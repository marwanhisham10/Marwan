`timescale 1ns/1ps

module top_tb();

    reg clk;
    reg rst_n;
    reg wr_en;
    reg rd_en;
    reg [7:0] addr;
    reg [19:0] din;
    
    wire [7:0] alu_out;
    wire a_is_zero;

    top_module dut (
        .clock(clk),
        .rst_n(rst_n),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .addr(addr),
        .din(din),
        .alu_out(alu_out),
        .a_is_zero(a_is_zero)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst_n = 0;
        wr_en = 0;
        rd_en = 0;
        addr = 0;
        din = 0;

        #10 rst_n = 1;

        //  write operation
        #10 wr_en = 1;
        addr = 8'd0;
        
        din = {1'b1, 3'b000, 8'd5, 8'd10}; 
        #10 wr_en = 0;

        // Read operation
        #20 rd_en = 1;
        addr = 8'd0;
        #10 rd_en = 0;

        
        #300 $stop;
    end

endmodule