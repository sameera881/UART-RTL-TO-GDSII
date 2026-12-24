
module uart_top (
    input wire clk,
    input wire reset_n,
    input wire start,
    input wire [7:0] data_in,

    output wire tx,
    output wire busy,
    output wire done,

    output wire [7:0] data_out,
    output wire data_valid,
    output wire framing_error
);

    // Internal loopback connection
    wire serial_data;

    assign serial_data = tx;

    // UART Transmitter
    uart_tx transmitter (
        .clk(clk),
        .reset_n(reset_n),
        .start(start),
        .data_in(data_in),
        .tx(tx),
        .busy(busy),
        .done(done)
    );

    // UART Receiver
    uart_rx receiver (
        .clk(clk),
        .reset_n(reset_n),
        .rx(serial_data),
        .data_out(data_out),
        .data_valid(data_valid),
        .framing_error(framing_error)
    );

endmodule
