
module Uart_tx(clk,reset,wr_en,data_in,tx,busy);
input clk,reset,wr_en;
input [7:0]data_in;  //8 bit of parallel data
output reg tx,busy;

parameter idle=3'b00;
parameter start=3'b01;
parameter data=3'b10;
parameter stop=3'b11;
parameter parity=3'b100; // even parity bit send state

wire P;  //even parity bit
assign P=^(data_reg);

reg [7:0]data_reg;
reg [2:0]index;
reg [2:0]state;

always @(posedge clk or posedge reset) begin
if (reset)
begin
tx <= 1'b1;
busy <= 1'b0;
index <= 0;
state <= idle;
end

else begin
//cases of all states 
case(state)
//idle state
idle: begin
tx <= 1'b1; 
busy <= 1'b0;
if(wr_en)
begin
state <= start;
data_reg <=data_in;
index <= 3'b0;
end
else state <= idle;
end

//start state
start: begin
tx <= 1'b0;
busy <= 1'b1;
if(tx_enb) state <= data;
else  state <= start;
end

// Data state
data : begin
tx <= data[index] //
if(tx_enb) begin
if(index < 7)
begin
index <= index + 1;
state <= data;
end
else state <= parity;
else state <= data;
end

//parity state
parity : begin 
tx <= P; 
if(tx_enb) state <= stop;
else state <= parity;
end

//stop state
stop : begin
tx <= 1'b1;
busy <= 1'b0;
if(tx_enb)
state <= idle;
else state <= stop;
default state <= idle;

endcase
end
end
endmodule












