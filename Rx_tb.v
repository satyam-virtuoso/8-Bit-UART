
`timescale 1ns/1ps
module Rx_tb();
reg clk,reset,rx,rx_enb;
wire busy,P;
wire [7:0]data_out;

Uart_Rx dut(clk,reset,rx,rx_enb,busy,data_out,P);
