`ifndef Main_decoder
`define Main_decoder 

module Main_decoder(op,branch,ResultSrc,MemWrite,ALUSrc,ImmSrc,RegWrite,ALUop);
input [6:0]op;
output ResultSrc,MemWrite,ALUSrc,RegWrite,branch;
output[1:0]ImmSrc,ALUop;
//interim wire 

assign ResultSrc = ((op==7'b0000011)|(op==7'b0110011) ? 1'b1 : 1'b0);
assign MemWrite = ((op==7'b0100011) ? 1'b1 : 1'b0);
assign ALUSrc = ((op==7'b0000011)|(op==7'b0100011) ? 1'b1 : 1'b0);
assign ImmSrc = ((op==7'b0100011) ? 2'b01 : (op==7'b1100011) ? 2'b10 : 2'b00);
assign RegWrite = ((op==7'b0000011)|(op==7'b0110011) ? 1'b1 : 1'b0);
assign ALUop =  ((op==7'b0110011) ? 2'b10 : (op==7'b1100011) ? 2'b01 : 2'b00);
assign branch= ((op==7'b1100011) ? 1'b1 : 1'b0);

endmodule 
`endif
