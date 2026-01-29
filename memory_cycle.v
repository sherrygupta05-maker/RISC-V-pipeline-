`include "data_memory.v"
module memory_cycle(clk,rst,RegWriteM,MemWriteM,WriteDataM,ResultSrcM,ALUResultM,PCPlus4M,RdM,PCPlus4W,ReadDataW,RdW,RegWriteW,ResultSrcW);
input clk,rst;
input RegWriteM,MemWriteM,ResultSrcM;
input [31:0] ALUResultM,PCPlus4M,WriteDataM;
input [4:0] RdM;
output [31:0]PCPlus4W,ReadDataW,ALUResultW;
output [4:0] RdW;
output RegWriteW,ResultSrcW;

//  initiate wires 
wire [31:0] ReadDataM;
//initiating wires 
reg [31:0] ALUResultM_r,PCPlus4M_r,ReadDataM_r;
reg [4:0] RdM_r;
reg RegWriteM_r,MemWriteM_r,WriteDatasM_r;
reg [1:0]ResultSrcM_r;

data_memory DM(.rst(rst),
               .clk(clk),
               .WE(MemWriteM),
               .A(ALUResultM),
               .WD(WriteDataM),
               .RD(ReadDataM));

always@(posedge clk or negedge rst)
begin 
if (rst == 1'b0)
begin
ALUResultM_r=32'h00000000;
PCPlus4M_r=32'h00000000;
ReadDataM_r = 32'h00000000;
RdM_r = 5'h00;
RegWriteM_r = 1'b0;
ResultSrcM_r = 2'b00;
end 
else
begin 
ALUResultM_r <= ALUResultM;
PCPlus4M_r <= PCPlus4M;
RdM_r <= RdM;
RegWriteM_r <= RegWriteM;
ReadDataM_r <= ReadDataM;
ResultSrcM_r <= ResultSrcM;
end 
end 
assign ALUResultW = ALUResultM_r;
assign PCPlus4W = PCPlus4M_r;
assign RdW = RdM_r;
assign RegWriteW = RegWriteM_r;
assign ReadDataW = ReadDataM_r;
assign ResultSrcW = ResultSrcM_r;
endmodule




