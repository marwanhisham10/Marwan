module edge_det (
    input clk,
    input rst_n,
    input sig,
    output edge_out
);

reg sig_d;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        sig_d <= 0;
    else
        sig_d <= sig;
end

assign edge_out = sig ^ sig_d;

endmodule