`timescale 1ns/1ps

module adders_tb();

    reg a, b, cin;
    
    wire sum_g, cout_g;
    wire sum_beh, cout_beh;
    wire sum_top, cout_top;

    Full_AdderG fa_gate (
        .a(a), .b(b), .cin(cin),
        .sum(sum_g), .cout(cout_g)
    );

    Full_Adder fa_beh (
        .a(a), .b(b), .cin(cin),
        .sum(sum_beh), .carry(cout_beh)
    );

    TopModule fa_struc (
        .a(a), .b(b), .cin(cin),
        .sum(sum_top), .carry(cout_top)
    );

    integer i;

    initial begin
        a = 0; b = 0; cin = 0;
        
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i;
            #10;
        end
        
        #10 $stop;
    end

endmodule