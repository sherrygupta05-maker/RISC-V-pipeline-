`ifndef register_file
`define register_file 

module register_file(clk,rst,A1,A2,A3,WD3,WE3,RD1,RD2);
input clk,rst,WE3;
input [4:0] A1,A2,A3;
input [31:0] WD3;
output[31:0] RD1,RD2;
reg [31:0] Registers [31:0];

always@(posedge clk)
begin 
if(WE3 & (A3 != 5'h00))
Registers[A3] <= WD3;
end 
assign RD1= (rst==1'b0) ? 32'd0 : Registers[A1];
assign RD2= (rst==1'b0) ? 32'd0 : Registers[A2];

initial
begin
Registers[0] = 32'h00000000;
end 

endmodule
`endif 

