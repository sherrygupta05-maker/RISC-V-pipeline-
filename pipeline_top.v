`include "PC_counter.v"
`include "PC_adder.v"
`include "Mux.v"
`include "Instruction_memory.v"
`include "Control_unit.v"
`include "register_file.v"
`include "sign_extend.v"
`include "ALU.v"
`include "data_memory.v"
`include "fetch_cycle.v"
`include "decode_cycle.v"
`include "execute_cycle.v"
`include "memory_cycle.v"
`include "writeback_cycle.v"
`include "hazard.v"

module pipeline_top(clk,rst);
///declaring inputs
input clk,rst;
// declaring wires
wire PCSrcE,RegWriteW,ALUSrcE,MemWriteE,ResultSrcE,branchE,RegWriteM,MemWriteM,ResultSrcM,ResultSrcW;
wire [2:0] ALUControlE;
wire [4:0] RdE,RdM,RdW;
wire [31:0] PCTargetE,InstrD,PCD,PCPlus4D,ResultW,RD1_E,RD2_E,Imm_ExtE,PCE,PCPlus4E,PCPlus4M,WriteDataM,ALUResultM;
wire [31:0] PCPlus4W,ALUResultW,ReadDataW;
wire [4:0] Rs1_E,Rs2_E;
wire [1:0] ForwardAE,ForwardBE;

//MODULE INSTANTIATION
fetch_cycle FC(.clk(clk), 
               .rst(rst), 
               .PCSrcE(PCSrcE), 
               .PCTargetE(PCTargetE), 
               .InstrD(InstrD), 
               .PCD(PCD), 
               .PCPlus4D(PCPlus4D));

decode_cycle DC(.clk(clk),
                .rst(rst),
                .InstrD(InstrD),
                .PCD(PCD),
                .PCPlus4D(PCPlus4D),
                .RegWriteE(RegWriteE),
                .ResultSrcE(ResultSrcE),
                .MemWriteE(MemWriteE),
                .branchE(branchE),
                .ALUSrcE(ALUSrcE),
                .ALUControlE(ALUControlE),
                .PCE(PCE),
                .RD1_E(RD1_E),
                .RD2_E(RD2_E),
                .Imm_ExtE(Imm_ExtE),
                .PCPlus4E(PCPlus4E),
                .RdE(RdE));

execute_cycle EC(.clk(clk),
                 .rst(rst),
                 .RD1_E(RD1_E),
                 .RD2_E(RD2_E),
                 .PCE(PCE),
                 .Imm_ExtE(Imm_ExtE),
                 .PCPlus4E(PCPlus4E),
                 .RdE(RdE),
                 .RegWriteE(RegWriteE),
                 .MemWriteE(MemWriteE),
                 .ALUSrcE(ALUSrcE),
                 .branchE(branchE),
                 .ResultSrcE(ResultSrcE),
                 .ALUControlE(ALUControlE),
                 .PCTargetE(PCTargetE),
                 .RegWriteM(RegWriteM),
                 .MemWriteM(MemWriteM),
                 .PCSrcE(PCSrcE),
                 .ResultSrcM(ResultSrcM),
                 .ALUResultM(ALUResultM),
                 .PCPlus4M(PCPlus4M),
                 .RdM(RdM),
                 .ResultW(ResultW),
                 .ForwardAE(ForwardAE),
                 .ForwardBE(ForwardBE));

memory_cycle MC(.clk(clk),
                .rst(rst),
                .RegWriteM(RegWriteM),
                .MemWriteM(MemWriteM),
                .WriteDataM(WriteDataM),
                .ResultSrcM(ResultSrcM),
                .ALUResultM(ALUResultM),
                .PCPlus4M(PCPlus4M),
                .RdM(RdM),
                .PCPlus4W(PCPlus4W),
                .ReadDataW(ReadDataW),
                .RdW(RdW),
                .RegWriteW(RegWriteW),
                .ResultSrcW(ResultSrcW));

writeback_cycle WC(.clk(clk),
                   .rst(rst),
                   .ResultSrcW(ResultSrcW),
                   .PCPlus4W(PCPlus4W),
                   .ReadDataW(ReadDataW),
                   .ALUResultW(ALUResultW),
                   .ResultW(ResultW));

hazard HC(.rst(rst), 
          .RegWriteM(RegWriteM),
          .RegWriteW(RegWriteW),
          .RdM(RdM),
          .RdW(RdW), 
          .Rs1_E(Rs1_E),
          .Rs2_E(Rs2_E),
          .ForwardAE(ForwardAE), 
          .ForwardBE(ForwardBE));

endmodule
