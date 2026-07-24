module pos_edge (
    input clk,
    input rst_n,
    input sig,
    output pe
);

reg sig_d;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        sig_d <= 0;
    else
        sig_d <= sig;
end

assign pe = sig & ~sig_d;

endmodule