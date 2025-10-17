module Uart_Receiver(clk,reset,rx,Rx_enb,busy,data_out,P);
input clk,reset,rx,Rx_enb;
output reg busy;
output reg data_out;

parameter idle=3'b000;
parameter start=3'b001;
parameter data=3'b010;
parameter stop=3'b011;
parameter parity=3'b100;

reg [1:0]state;
reg [2:0]index;

always @(posedge clk or posedge reset) begin
if(reset) begin
busy <= 1'b0;
index <= 0;
data_out <= 0;
state <= idle;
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
if(tx_enb) state <= data;
else state <= start;
end

//data state
data : begin
data_out[index] <= Rx;  //taking serial data in data_out(8but)
if(tx_enb) begin
if(index<7)
index <= index + 1;
state <= data;
else begin 
index <= 0;
state <= parity ;
end
else state <= data;
end

//parity state
parity : begin
p<=Rx; //parity bit
busy <= 1'b1;
if(tx_enb) 
state <= stop;
else
state <= parity;
end

//stop state
stop : begin
busy <= 1'b0;
if(tx_enb)
state <= idle;
else state <=stop;
end

default : state <= ideal
endcase
end
end


endmodule







































