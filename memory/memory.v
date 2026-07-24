module memory #(parameter AWIDTH=5, parameter DWIDTH=8) (
  input  [AWIDTH-1:0] addr,
  inout  [DWIDTH-1:0] data,   
  input  clk, 
  input  wr, 
  input  rd
);
 
  reg [DWIDTH-1:0] memory_array [0:31];
    reg [DWIDTH-1:0] read_data;
  
  always @(posedge clk) begin
    if (wr) begin
      memory_array[addr] <= data;
    end else if (rd) begin  
      read_data <= memory_array[addr];
    end
  end 
endmodule
