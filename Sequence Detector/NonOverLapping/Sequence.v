module seq_non_overlap (
    input clk,
    input rst_n,
    input x,
    output reg y
);

reg [2:0] state, next;

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) 
        state <= 0;
    else 
        state <= next;
end

always @(*) begin
    next = state;
    y = 0;
    
    case(state)
        0: next = x ? 1 : 0;
        1: next = x ? 2 : 0;
        2: next = x ? 2 : 3;
        3: next = x ? 4 : 0;
        4: next = x ? 2 : 5;
        5: next = x ? 6 : 0;
        6: begin
            y = 1;
            next = x ? 1 : 0;
        end
        default: next = 0;
    endcase
end

endmodule