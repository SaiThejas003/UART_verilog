module baud_gen(
    input clk,
    input rst,
    output tx_en,
    output rx_en
);

reg [12:0] tx_count;
reg [9:0]  rx_count;

always @(posedge clk)
begin
    if(rst)
        tx_count <= 13'd0;
    else if(tx_count == 13'd5208)
        tx_count <= 13'd0;
    else
        tx_count <= tx_count + 1'b1;
end

always @(posedge clk)
begin
    if(rst)
        rx_count <= 10'd0;
    else if(rx_count == 10'd325)
        rx_count <= 10'd0;
    else
        rx_count <= rx_count + 1'b1;
end

assign tx_en = (tx_count == 13'd0);
assign rx_en = (rx_count == 10'd0);

endmodule
