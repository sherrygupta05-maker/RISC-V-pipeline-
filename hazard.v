module hazard(rst, RegWriteM, RegWriteW, RdM, RdW, Rs1_E,Rs2_E, ForwardAE, ForwardBE);
input rst, RegWriteM, RegWriteW;
input [4:0] RdM, RdW, Rs1_E, Rs2_E;
output [1:0] ForwardAE,ForwardBE;

assign ForwardAE = (rst == 1'b0) ? 2'b00 :
                   ((RegWriteM == 1'b1) & (RdM != 5'h00) & (RdM == Rs1_E)) ? 2'b10 :
                   ((RegWriteW == 1'b1) & (RdW != 5'h00) & (RdW == Rs1_E)) ? 2'b01 : 2'b00;

assign ForwardBE = (rst == 1'b0) ? 2'b00 :
                   ((RegWriteM == 1'b1) & (RdM != 5'h00) & (RdM == Rs2_E)) ? 2'b10 :
                   ((RegWriteW == 1'b1) & (RdW != 5'h00) & (RdW == Rs2_E)) ? 2'b01 : 2'b00;
endmodule


