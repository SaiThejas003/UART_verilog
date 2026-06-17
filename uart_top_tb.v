`timescale 1ns/1ps

module uart_top_tb;

reg clk;
reg rst;
reg wr_en;
reg rdy_cr;
reg [7:0] data_in;

wire tx;
wire busy;
wire rdy;
wire [7:0] data_out;

uart_top dut (
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rdy_cr(rdy_cr),
    .data_in(data_in),
    .tx(tx),
    .busy(busy),
    .rdy(rdy),
    .data_out(data_out)
);

initial begin
    clk = 0;
    forever #10 clk = ~clk;
end

initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0, uart_top_tb);

    rst = 1;
    wr_en = 0;
    rdy_cr = 0;
    data_in = 8'h00;

    #100;
    rst = 0;

    #100;
    data_in = 8'hA5;
    wr_en = 1;

    #20;
    wr_en = 0;

    wait(rdy == 1);

    $display("Time=%0t Received=%h", $time, data_out);

    #100;
    rdy_cr = 1;

    #20;
    rdy_cr = 0;

    #1000;
    $finish;
end

endmodule
