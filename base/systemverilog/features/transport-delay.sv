`timescale 1ns/1ps

module transport_delay;
    logic signal_in = 1'b0;
    logic signal_out = 1'b0;

    // Intra-assignment nonblocking delay queues every edge without pulse rejection.
    always @(signal_in) begin
        signal_out <= #5 signal_in;
    end

    initial begin
        #10 signal_in = 1'b1;
        #2  signal_in = 1'b0; // 2 ns pulse preserved at t = 15..17 ns
        #4  $display("t=%0t signal_out=%0b", $time, signal_out);
        #2  $display("t=%0t signal_out=%0b", $time, signal_out);
        #5  $finish;
    end
endmodule
