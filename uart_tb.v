module tb_uart_top;

reg clk;
reg rst;
reg wr_en;
reg rdy_cr;
reg [7:0] data_in;

wire tx;
wire busy;
wire rdy;
wire [7:0] data_out;

uart_top uut (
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

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    wr_en = 0;
    rdy_cr = 0;
    data_in = 8'h00;

    #50;
    rst = 0;

    #20;
    data_in = 8'hA5;
    wr_en = 1;

    #10;
    wr_en = 0;

    #5000;

    rdy_cr = 1;
    #20;
    rdy_cr = 0;

    #200;

    data_in = 8'h3C;
    wr_en = 1;

    #10;
    wr_en = 0;

    #5000;

    rdy_cr = 1;
    #20;
    rdy_cr = 0;

    #500;

    $finish;
end

initial begin
    $monitor("t=%0t | TX=%b | BUSY=%b | DATA_IN=%h | DATA_OUT=%h | RDY=%b",
              $time, tx, busy, data_in, data_out, rdy);
end
initial begin
	$dumpfile("uart.vcd");
	$dumpvars(0,tb_uart_top);
end

endmodule
