module Uart_Rx(clk,reset,rx,rx_enb,busy,data_out,P);
input clk,reset,rx,rx_enb;
output reg busy,P;
output reg [7:0]data_out;

parameter idle=3'b000;
parameter start=3'b001;
parameter data=3'b010;
parameter stop=3'b011;
parameter parity=3'b100;

reg [2:0]state;
reg [2:0]index;

always @(posedge clk or posedge reset) begin
if(reset) begin
busy <= 1'b0;
index <= 0;
data_out <= 0;
state <= idle;
P<=1'b0;
end
else begin
//cases of all states
case (state)
//idle state
idle : begin
busy <= 1'b0;
if(!rx) state <= start; //start bit arrived at receiver
else state <= idle;
end

//start state
start : begin
busy <= 1'b1;
data_out <= 0;
if(rx_enb) state <= data;
else state <= start;
end

//data state
data : begin
data_out[index] <= rx;  //taking serial data in data_out(8but)
if(rx_enb) begin
if(index<7)
begin
index <= index + 1;
state <= data;
end
else begin 
index <= 0;
state <= parity ;
end
end
else state <= data;
end

//parity state
parity : begin
P <= rx; //parity bit
busy <= 1'b1;
if(rx_enb) 
state <= stop;
else
state <= parity;
end

//stop state
stop : begin
busy <= 1'b0;
if(rx_enb)
state <= idle;
else state <=stop;
end

default : state <= idle;
endcase
end
end


endmodule 







































