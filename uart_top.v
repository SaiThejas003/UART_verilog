module uart_top(
    input clk,
    input rst,
    input wr_en,
    input rdy_cr,
    input [7:0] data_in,
    output tx,
    output busy,
    output rdy,
    output [7:0] data_out
);


wire tx_en;
wire rx_en;

baud_gen bg (
    .clk(clk),
    .rst(rst),
    .tx_en(tx_en),
    .rx_en(rx_en)
);


transmitter txd (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .enb(tx_en),
    .data_in(data_in),
    .tx(tx),
    .busy(busy)
);

receiver rxd (
    .clk(clk),
    .rst(rst),
    .rdy_cr(rdy_cr),
    .rx(tx),          
    .clk_en(rx_en),
    .rdy(rdy),
    .data_out(data_out)
);

endmodule
