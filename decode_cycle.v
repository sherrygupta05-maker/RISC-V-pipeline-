`include "Control_unit.v"
`include "register_file.v"
`include "sign_extend.v"

module decode_cycle(clk,rst,InstrD,PCD,PCPlus4D,RegWriteE,ResultSrcE,MemWriteE,branchE,ALUSrcE,ALUControlE,PCE,RD1_E,RD2_E,Imm_ExtE,PCPlus4E,Rs1_E,Rs2_E,RdE);
// declaring inputs and outputs
input [31:0] InstrD,PCD,PCPlus4D,ResultW;
input [4:0] RDW;
input clk,rst,RegWriteW;
output RegWriteE,ResultSrcE,MemWriteE,branchE,ALUSrcE;
output [2:0] ALUControlE;
output [31:0] RD1_E,RD2_E,PCE,Imm_ExtE,PCPlus4E;
output [4:0] RdE,Rs1_E,Rs2_E;

// declaring wires
wire RegWriteD,ResultSrcD,MemWriteD,branchD,ALUSrcD;
wire [2:0] ALUControlD;
wire [1:0] ImmSrcD;
wire [31:0]RD1_D,RD2_D,Imm_Ext_D;

//registers
reg RegWriteD_r,ResultSrcD_r,MemWriteD_r,branchD_r,ALUSrcD_r;
reg [31:0] RD1_D_r,RD2_D_r,PCD_r,PCPlus4D_r,Imm_ExtD_r,ImmSrcD_r;
reg [2:0] ALUControlD_r;
reg [4:0]RdD_r,Rs1_D_r,Rs2_D_r;

Control_unit CU(.op(InstrD[6:0]),
                .branch(branchD),
                .ResultSrc(ResultSrcD),
                .MemWrite(MemWriteD),
                .ALUSrc(ALUSrcD),
                .ImmSrc(ImmSrcD),
                .RegWrite(RegWriteD),
                .funct3(InstrD[14:12]),
                .funct7(InstrD[31:25]),
                .ALUControl(ALUControlD));

register_file rf(.clk(clk),
                 .rst(rst),
                 .A1(InstrD[19:15]),
                 .A2(InstrD[24:20]),
                 .A3(RDW),
                 .WD3(ResultW),
                 .WE3(RegWriteW),
                 .RD1(RD1_D),
                 .RD2(RD2_D));

Sign_Extend extension (.In(InstrD[31:0]),
                        .Imm_Ext(Imm_Ext_D),
                        .ImmSrc(ImmSrcD)
                        );


always@(posedge clk or negedge rst)
begin
if(rst==1'b0)
begin 
RegWriteD_r<= 1'b0;
ResultSrcD_r <= 1'b0;
MemWriteD_r <= 1'b0;
branchD_r <= 1'b0;
ALUSrcD_r <= 1'b0;
ALUControlD_r <= 3'b000;
RdD_r <=5'b00;
PCD_r <= 32'h00000000;
Imm_ExtD_r <= 32'h00000000;
PCPlus4D_r <= 32'h00000000;
RD1_D_r <= 32'h00000000;
RD2_D_r <= 32'h00000000;
end 
else 
begin
RegWriteD_r <= RegWriteD;
ResultSrcD_r <= ResultSrcD;
MemWriteD_r <= MemWriteD;
branchD_r <= branchD;
ALUSrcD_r <= ALUSrcD;
ALUControlD_r <= ALUControlD;
PCD_r <= PCD;
Imm_ExtD_r <= Imm_Ext_D;
PCPlus4D_r <= PCPlus4D;
Rs1_D_r <= InstrD[19:15];
Rs2_D_r <= InstrD[24:20];
RdD_r <= InstrD[11:7];
end 
end 

assign RegWriteE = RegWriteD_r;
assign ResultSrcE = ResultSrcD_r;
assign MemWriteE = MemWriteD_r;
assign branchE = branchD_r;
assign ALUSrcE = ALUSrcD_r;
assign ALUControlE = ALUControlD_r;
assign RD1_E = RD1_D_r;
assign RD2_E = RD2_D_r;
assign PCE = PCD_r;
assign Imm_ExtE = Imm_ExtD_r;
assign PCPlus4E = PCPlus4D_r;
assign RdE = RdD_r;
assign Rs1_E = Rs1_D_r;
assign Rs2_E = Rs2_D_r;
endmodule


  
