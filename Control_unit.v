`ifndef Control_unit
`define Control_unit 
`include "Main_decoder.v"
`include "ALU_decoder.v"

module Control_unit(op,branch,ResultSrc,MemWrite,ALUSrc,ImmSrc,RegWrite,funct3,funct7,ALUControl);

input [6:0]op,funct7;
input [2:0]funct3;
output ResultSrc,MemWrite,ALUSrc,RegWrite,branch;
output [2:0] ALUControl;
output[1:0]ImmSrc;
wire [1:0]ALUop;

Main_decoder md(.op(op),
                .branch(branch),
                .ResultSrc(ResultSrc),
                .MemWrite(MemWrite),
                .ALUSrc(ALUSrc),
                .ImmSrc(ImmSrc),
                .RegWrite(RegWrite),
                .ALUop(ALUop));

ALU_decoder Ad(.funct3(funct3),
               .funct7(funct7),
               .op(op),
               .ALUop(ALUop),
               .ALUControl(ALUControl));

endmodule
`endif