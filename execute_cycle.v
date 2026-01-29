`include "ALU.v"
`include "Mux.v"
`include "PC_adder.v"

module execute_cycle(clk,rst,RD1_E,RD2_E,PCE,Imm_ExtE,PCPlus4E,RdE,RegWriteE,MemWriteE,ALUSrcE,branchE,ResultSrcE,ALUControlE,PCTargetE,RegWriteM,MemWriteM,PCSrcE,ResultSrcM,ALUResultM,PCPlus4M,RdM,ResultW,ForwardAE,ForwardBE);
//declaring inputs 
input clk,rst;
input [31:0] RD1_E,RD2_E,PCE,Imm_ExtE,PCPlus4E,ResultW;
input [4:0] RdE;
input RegWriteE,MemWriteE,ALUSrcE,branchE,ResultSrcE;
input [2:0] ALUControlE;
input [1:0] ForwardAE,ForwardBE;


// outputs
output [31:0] PCTargetE;
output RegWriteM,MemWriteM,PCSrcE,ResultSrcM;
output [31:0] ALUResultM,PCPlus4M,WriteDataM;
output [4:0] RdM;
// declaring wires hehe
wire [31:0] SrcAE, SrcBE,Src_B,ResultE;
wire ZeroE;

//declaring registers
reg RegWriteE_r,MemWriteE_r,ResultSrcE_r;
reg [4:0] RdE_r;
reg [31:0] PCPlus4E_r,ResultE_r,RD2_E_r;

Mux_3_by_1 scra_mux (.a(RD1_E),
                     .b(ResultW),
                     .c(ALUResultM),
                     .s(ForwardAE),
                     .d(SrcAE));

Mux_3_by_1 srcb_mux (.a(RD2_E),
                     .b(ResultW),
                     .c(ALUResultM),
                     .s(ForwardBE),
                     .d(Src_B));
Mux ALUMUX (.a(Src_B),
            .b(Imm_ExtE),
            .s(ALUSrcE),
            .c(SrcBE));


PC_adder Add(.a(PCE),
             .b(Imm_ExtE),
             .c(PCTargetE));

ALU ALU_EXE(.a(SrcAE),
            .b(SrcBE),
            .ALUControl(ALUControlE),
            .Result(ResultE),
            .Zero(ZeroE),
            .Negative(),
            .Carry(),
            .Overflow());

always@(posedge clk or negedge rst)
begin
if(rst==1'b0)
begin
RegWriteE_r <= 1'b0;
MemWriteE_r <= 1'b0;
ResultSrcE_r <= 1'b0;
RdE_r <= 5'b00;
PCPlus4E_r <= 32'h00000000;
RD2_E_r <= 32'h00000000;
ResultE_r <= 32'h00000000;
end 
else
begin
RegWriteE_r <= RegWriteE;
MemWriteE_r <= MemWriteE;
ResultSrcE_r <= ResultSrcE;
RdE_r <= RdE;
PCPlus4E_r <= PCPlus4E;
RD2_E_r <= Src_B;
ResultE_r <= ResultE; 
end 
end 
//Output assignments
assign PCSrcE = ZeroE & branchE;
assign WriteDataM = RD2_E_r; 
assign RegWriteM = RegWriteE_r;
assign MemWriteM = MemWriteE_r;
assign ResultSrcM = ResultSrcE_r;
assign ALUResultM = ResultE_r;
assign PCPlus4M = PCPlus4E_r;
assign RdM = RdE_r;

endmodule

