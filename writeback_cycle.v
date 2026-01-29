`include "Mux.v"
module writeback_cycle(clk,rst,ResultSrcW,PCPlus4W,ReadDataW,ALUResultW,ResultW);
input clk,rst,ResultSrcW;
input [31:0] PCPlus4W,ReadDataW,ALUResultW;
output [31:0] ResultW;

Mux MW(.a(ALUResultW),
       .b(ReadDataW),
       .s(ResultSrcW),
       .c(ResultW));

endmodule
