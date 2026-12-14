`timescale 1ns/1ps

module inertial_delay;
    logic signal_in = 1'b0;
    wire  signal_out;

    // Continuous assignment delay rejects pulses shorter than 5 ns.
    assign #5 signal_out = signal_in;

    initial begin
        #10 signal_in = 1'b1;
        #2  signal_in = 1'b0; // 2 ns glitch: suppressed
        #8  signal_in = 1'b1; // 10 ns pulse starting at t = 20 ns
        #6  $display("t=%0t signal_out=%0b", $time, signal_out);
        #4  signal_in = 1'b0;
        #10 $finish;
    end
endmodule
