
module uart_top(clk,reset,data_in,wr_en,busyTX,busyRX,data_out,P);
input clk,reset,wr_en;
input [7:0]data_in;
output busyTX,busyRX,P;
output [7:0]data_out;

wire tx_enb,rx_enb;
wire tx_rx;
baud_rate_generator BRG(clk,tx_enb,rx_enb);
Uart_tx Tx(clk,reset,wr_en,tx_enb,data_in,tx_rx,busyTX);
Uart_Rx Rx(clk,reset,tx_rx,rx_enb,busyRX,data_out,P);

endmodule
