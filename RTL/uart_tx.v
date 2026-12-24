module uart_tx (
    input wire clk,
    input wire reset_n,
    input wire start,
    input wire [7:0] data_in,

    output reg tx,
    output wire busy,
    output reg done
);
    // Baud rate divider
    parameter CLK_FREQ = 50000000;
    parameter BAUD_RATE = 9600;

    localparam BAUD_DIV = CLK_FREQ / BAUD_RATE;

    // FSM states
    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;

    // Internal registers
    reg [31:0] baud_counter;
    reg [2:0] bit_counter;
    reg [7:0] shift_reg;

    wire baud_tick;

    assign baud_tick = (baud_counter == BAUD_DIV - 1);

    assign busy = (state != IDLE);

    // Baud counter
    always @(posedge clk) begin
        if (!reset_n)
            baud_counter <= 0;

        else if ((state == IDLE && start) || baud_tick)
            baud_counter <= 0;

        else if (state != IDLE)
            baud_counter <= baud_counter + 1;

        else
            baud_counter <= 0;
    end

    // Transmitter FSM
    always @(posedge clk) begin

        if (!reset_n) begin
            state       <= IDLE;
            shift_reg   <= 0;
            bit_counter <= 0;
            tx          <= 1;
            done        <= 0;
        end

        else begin
            case (state)
                IDLE: begin
                    tx <= 1;

                    if (start) begin
                        done        <= 0;
                        shift_reg   <= data_in;
                        bit_counter <= 0;
                        tx          <= 0;
                        state       <= START;
                    end
                end

                START: begin
                    if (baud_tick) begin
                        tx          <= shift_reg[0];
                        shift_reg   <= {1'b0, shift_reg[7:1]};
                        bit_counter <= 0;
                        state       <= DATA;
                    end
                end

                DATA: begin
                    if (baud_tick) begin

                        if (bit_counter == 7) begin
                            tx    <= 1;
                            state <= STOP;
                        end

                        else begin
                            tx          <= shift_reg[0];
                            shift_reg   <= {1'b0, shift_reg[7:1]};
                            bit_counter <= bit_counter + 1;
                        end
                    end
                end

                STOP: begin
                    if (baud_tick) begin
                        tx    <= 1;
                        done  <= 1;
                        state <= IDLE;
                    end
                end

                default: begin
                    state <= IDLE;
                    tx    <= 1;
                end

            endcase
        end
    end
endmodule
