`ifndef ALU_decoder
`define ALU_decoder 

module ALU_decoder (funct3,funct7,op,ALUop,ALUControl);
input [2:0]funct3;
input [1:0] ALUop;
input [6:0]funct7,op;
output [2:0] ALUControl;
//interim wire
wire[1:0] con;
assign con = {op[5],funct7[5]};
assign ALUControl = (ALUop == 2'b00) ? 3'b000:
                    (ALUop == 2'b01) ? 3'b001:
                    ((ALUop == 2'b10) & (funct3 == 3'b000) & (con != 2'b11)) ? 3'b000:
                    ((ALUop == 2'b10) & (funct3 == 3'b000) & (con == 2'b11)) ? 3'b001:
                    ((ALUop == 2'b10) & (funct3 == 3'b010))? 3'b101:
                    ((ALUop == 2'b10) & (funct3 == 3'b110))? 3'b011:
                    ((ALUop == 2'b10) & (funct3 == 3'b111))? 3'b010:
                                                             3'b000;

endmodule
`endif                 