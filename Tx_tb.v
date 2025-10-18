`timescale 1ns/1ps
module Tx_tb();
reg clk,reset,wr_en,tx_enb;
reg [7:0]data_in;
wire tx,busy;
Uart_tx dut(clk,reset,wr_en,tx_enb,data_in,tx,busy);

initial begin
clk=0;
forever #10 clk = ~clk;
end

initial begin
$monitor("Time= %0t,wr_en=%b,tx_en=%b,| tx=%b |,busy=%b",$time,wr_en,tx_enb,tx,busy);
clk=0;
reset=0;
wr_en=0;
data_in=8'b11011011;
$display("----reset---");
reset=1;
#20;
reset=0;
$display("---transmission---");
wr_en=1;
tx_enb=1;

#1000;
$finish;
end

endmodule
