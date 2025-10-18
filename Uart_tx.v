
module Uart_tx(clk,reset,wr_en,tx_enb,data_in,tx,busy);
input clk,reset,wr_en,tx_enb;
input [7:0]data_in;  //8 bit of parallel data
output reg tx,busy;

parameter idle=3'b000;
parameter start=3'b001;
parameter data=3'b010;
parameter stop=3'b011;
parameter parity=3'b100; // even parity bit send state

reg [7:0]data_reg;
reg [2:0]index;
reg [2:0]state;

wire P;  //even parity bit
assign P=^(data_reg);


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
data_reg <=data_in;
state <= start;
index <= 3'b0;
busy <= 1'b1;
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
tx <= data_reg[index]; //
if(tx_enb) begin
if(index < 7)
begin
index <= index + 1;
state <= data;
end
else state <= parity;
end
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
end
default state <= idle;

endcase
end
end
endmodule












