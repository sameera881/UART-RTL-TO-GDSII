
`timescale 1ns/1ps

module uart_top_tb;

    reg clk;
    reg reset_n;
    reg start;
    reg [7:0] data_in;

    wire tx;
    wire busy;
    wire done;
    wire [7:0] data_out;
    wire data_valid;
    wire framing_error;

    reg test_completed;

    uart_top uut (
        .clk(clk),
        .reset_n(reset_n),
        .start(start),
        .data_in(data_in),
        .tx(tx),
        .busy(busy),
        .done(done),
        .data_out(data_out),
        .data_valid(data_valid),
        .framing_error(framing_error)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Main test sequence
    initial begin

        $dumpfile("uart.vcd");
        $dumpvars(0, uart_top_tb);

        reset_n = 0;
        start = 0;
        data_in = 8'b10110010;
        test_completed = 0;

        // Reset
        repeat (5) @(negedge clk);
        reset_n = 1;

        repeat (5) @(negedge clk);

        // Start transmission
        start = 1'b1;

        $display("TRANSMISSION STARTED");

        // Wait for received data
        wait(data_valid == 1'b1);
        #1;

        if ((data_out === data_in) &&
            (framing_error === 1'b0)) begin

            $display("------------------------------");
            $display("UART TEST PASSED");
            $display("Input Data  = %b", data_in);
            $display("Output Data = %b", data_out);
            $display("Framing Error = %b", framing_error);
            $display("------------------------------");

        end
        else begin

            $display("------------------------------");
            $display("UART TEST FAILED");
            $display("Input Data  = %b", data_in);
            $display("Output Data = %b", data_out);
            $display("Framing Error = %b", framing_error);
            $display("------------------------------");

        end

        // Wait for TX completion
        wait(done == 1'b1);

        // Lower start before the next clock edge
        #1;
        start = 1'b0;

        $display("TRANSMISSION COMPLETED");
        $display("START = %b", start);
        $display("BUSY  = %b", busy);
        $display("DONE  = %b", done);

        // Keep waveform visible after completion
        #60000;

        test_completed = 1;
        $finish;
    end

    // Simulation timeout
    initial begin
        #1500000;

        if (test_completed == 0)
            $display("UART TEST FAILED: TIMEOUT");

        $finish;
    end

    // Signal monitor
    initial begin
        $monitor("TIME=%0t | START=%b | BUSY=%b | DONE=%b | TX=%b | DATA_OUT=%b | DATA_VALID=%b",
                $time, start, busy, done, tx, data_out, data_valid);
    end

endmodule
