module receiver(
    input clk,
    input rst,
    input rdy_cr,
    input rx,
    input clk_en,
    output reg rdy,
    output reg [7:0] data_out
);

parameter start_state = 2'b00;
parameter data_state  = 2'b01;
parameter stop_state  = 2'b10;

reg [1:0] state;
reg [2:0] index;
reg [4:0] sample;
reg [7:0] temp_reg;

always @(posedge clk)
begin
    if(rst)
    begin
        state    <= start_state;
        index    <= 0;
        sample   <= 0;
        temp_reg <= 0;
        data_out <= 0;
        rdy      <= 0;
    end
    else
    begin
        if(rdy_cr)
            rdy <= 0;

        if(clk_en)
        begin
            case(state)

            start_state:
            begin
                if(rx == 0)
                begin
                    if(sample == 5'd15)
                    begin
                        state    <= data_state;
                        sample   <= 0;
                        index    <= 0;
                        temp_reg <= 0;
                    end
                    else
                        sample <= sample + 1'b1;
                end
                else
                    sample <= 0;
            end

            data_state:
            begin
                if(sample == 5'd15)
                begin
                    sample <= 0;

                    temp_reg[index] <= rx;

                    if(index == 3'd7)
                        state <= stop_state;
                    else
                        index <= index + 1'b1;
                end
                else
                    sample <= sample + 1'b1;
            end

            stop_state:
            begin
                if(sample == 5'd15)
                begin
                    data_out <= temp_reg;
                    rdy      <= 1'b1;
                    sample   <= 0;
                    state    <= start_state;
                end
                else
                    sample <= sample + 1'b1;
            end

            default:
                state <= start_state;

            endcase
        end
    end
end

endmodule
