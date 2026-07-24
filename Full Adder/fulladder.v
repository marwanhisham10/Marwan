module Full_AdderG(
    input wire a,
    input wire b,
    input wire cin,
    output wire sum,
    output wire cout
);

wire x, y, z;

assign x = a ^ b;
assign sum = cin ^ x;
assign z = a & b;
assign y = x & cin; 
assign cout = y | z;

endmodule

// ------------------------------------------------------

module Full_Adder(
    input wire a,
    input wire b,
    input wire cin,
    output reg sum,
    output reg carry
);

always @(*) begin
    {carry, sum} = a + b + cin;
end

endmodule

// ----------------------------------------------------------

module half_adder (
    input wire a,
    input wire b,
    output reg s,
    output reg c
);

always @(*) begin
    {c, s} = a + b;
end

endmodule

// ----------------------------------------------------------

module TopModule (
    input wire a, 
    input wire b, 
    input wire cin,
    output wire sum, 
    output wire carry
);

wire s1, c1, c2;

half_adder full1 (
    .a(a),
    .b(b),
    .s(s1),
    .c(c1)
);

half_adder full2 (
    .a(s1),
    .b(cin),
    .s(sum),
    .c(c2)
);

assign carry = c1 | c2;

endmodule