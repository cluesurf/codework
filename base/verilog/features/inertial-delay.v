`timescale 1ns/1ps
module inertial_delay_demo;
    reg  in_sig = 1'b0;
    wire out_sig;

    // Continuous assignment delay filters pulses shorter than 5 ns
    assign #5 out_sig = in_sig;

    initial begin
        $monitor("t=%0t in=%b out=%b", $time, in_sig, out_sig);
        #10 in_sig = 1'b1;
        #2  in_sig = 1'b0; // 2 ns glitch suppressed
        #8  in_sig = 1'b1; // 10 ns pulse appears at t=25 ns
        #10 in_sig = 1'b0;
        #10 $finish;
    end
endmodule
