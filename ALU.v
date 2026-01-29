`ifndef ALU
`define ALU

module ALU (a,b,ALUControl,Result,Zero,Negative,Carry,Overflow);
input [31:0] a,b;
input [2:0] ALUControl;
output Zero,Negative,Carry,Overflow;
output [31:0] Result;
// interim wires
wire cout;
wire [31:0] sum;
// assigning stuff 
assign a_and_b = a & b;
assign a_or_b = a | b;
assign not_b = ~b;
assign mux_1 = (ALUControl[0]==0) ? b : not_b;
assign x_or = a[31] ^ sum[31];
assign x_nor = ~(ALUControl[0] ^ a[31] ^ b[31]);
assign {count,sum}= mux_1 + a + ALUControl[0];

assign mux_2  =  (ALUControl==2'b00) ? sum:
                 (ALUControl==2'b01) ? sum:
                 (ALUControl==2'b10) ? a_and_b : a_or_b;

assign Result = mux_2;
assign zero = & (~Result);
assign Negative = Result[31];
assign Carry = (~ALUControl[1] & cout);
assign Overflow = (x_or & x_nor & (~ALUControl[1]));

endmodule
`endif

        


