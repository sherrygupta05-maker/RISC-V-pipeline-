`ifndef data_memory
`define data_memory 

module data_memory(rst,clk,WE,A,WD,RD);
input rst,clk,WE;
input [31:0] A,WD;
output [31:0] RD;
reg [31:0] mem [1023:0];
always@(posedge clk)
begin
if (WE == 1'b1)
begin 
mem[A] <= WD;
end 
end 
assign RD = (rst == 1'b0) ? 32'd0 : mem[A];
initial 
begin
mem[0] = 32'h00000000;
//mem[40] = 32'h00000002;
end 
endmodule 
`endif

