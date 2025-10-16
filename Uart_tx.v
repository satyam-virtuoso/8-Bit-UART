
module Uart_tx(clk,reset,wr_en,data_in,tx,busy);
input clk,reset,wr_en;
input [7:0]data_in;  //8 bit of parallel data
output reg tx,busy;

parameter idle=2'b00;
parameter start=2'b01;
parameter data=2'b10;
parameter stop=2'b11;

reg [7:0]data_reg;
reg [2:0]index;
reg [2:0]state;

always @(posedge clk or posedge reset) begin
if (reset)
begin
tx <= 1'b1;
busy <= 1'b0;
index <= 1'b0;
state <= idle;
end
else begin
case(state)
idle: begin
tx <= 1'b1; 
busy <= 1'b0;
if(wr_en)
state <= start;
data_reg <=data_in;



end
endcase
end
end
endmodule












