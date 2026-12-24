
module uart_rx (
    input wire clk,
    input wire reset_n,
    input wire rx,

    output reg [7:0] data_out,
    output reg data_valid,
    output reg framing_error
);

    parameter CLK_FREQ = 50000000;
    parameter BAUD_RATE = 9600;

    localparam BAUD_DIV = CLK_FREQ / BAUD_RATE;

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;

    reg [31:0] baud_counter;
    reg [2:0] bit_counter;
    reg [7:0] shift_reg;

    // Synchronize asynchronous RX input
    reg rx_sync1, rx_sync2;

    wire sample_tick;

    always @(posedge clk) begin
        if (!reset_n) begin
            rx_sync1 <= 1'b1;
            rx_sync2 <= 1'b1;
        end
        else begin
            rx_sync1 <= rx;
            rx_sync2 <= rx_sync1;
        end
    end

    // Receiver FSM
    always @(posedge clk) begin

        if (!reset_n) begin
            state         <= IDLE;
            baud_counter  <= 0;
            bit_counter   <= 0;
            shift_reg     <= 0;
            data_out      <= 0;
            data_valid    <= 0;
            framing_error <= 0;
        end

        else begin
            case (state)
                IDLE: begin
                    baud_counter <= 0;
                    if (rx_sync2 == 1'b0) begin
                        data_valid <= 0;
                        state <= START;
                    end
                end

                START: begin
                    if (baud_counter == (BAUD_DIV/2 - 1)) begin
                        baud_counter <= 0;

                        if (rx_sync2 == 1'b0) begin
                            state <= DATA;
                            bit_counter <= 0;
                        end
                        else begin
                            state <= IDLE;
                        end
                    end
                    else begin
                        baud_counter <= baud_counter + 1;
                    end
                end

                DATA: begin
                    if (baud_counter == BAUD_DIV - 1) begin
                        baud_counter <= 0;

                        shift_reg <= {rx_sync2, shift_reg[7:1]};

                        if (bit_counter == 7)
                            state <= STOP;
                        else
                            bit_counter <= bit_counter + 1;
                    end

                    else begin
                        baud_counter <= baud_counter + 1;
                    end
                end

                STOP: begin
                    if (baud_counter == BAUD_DIV - 1) begin
                        baud_counter <= 0;
                        if (rx_sync2 == 1'b1) begin
                            data_out   <= shift_reg;
                            data_valid <= 1'b1;
                        end
                        else begin
                            framing_error <= 1'b1;
                        end
                        state <= IDLE;
                    end
                    else begin
                        baud_counter <= baud_counter + 1;
                    end
                end

                default: begin
                    state <= IDLE;
                    baud_counter <= 0;
                end
            endcase
        end
    end

endmodule
