
`timescale 1ns/1ps
module Rx_tb();
reg clk,reset,rx,rx_enb;
wire busy,P;
wire [7:0]data_out;

Uart_Rx dut(clk,reset,rx,rx_enb,busy,data_out,P);

initial begin
clk=0;
forever #10 clk=~clk;
end

initial begin 

clk=0;
reset=0;
rx=1;
rx_enb=0;
$display("---reset---");
reset=1;
#30
$display("---reception---");
//start bit
rx=0; //start bit received
rx_enb=1;
reset=0;
#40;
rx=1; #20;
rx=1; #20; 
rx=0; #20;
rx=1; #20;
rx=1; #20;
rx=0; #20;
rx=1; #20;
rx=1; #20;
rx=0; #20; //parity bit

//stop bit
rx=1;
#20;
#100;
$finish;
end
endmodule
