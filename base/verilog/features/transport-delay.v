`timescale 1ns/1ps
module transport_delay_demo;
    reg in_sig  = 1'b0;
    reg out_sig = 1'b0;

    // Nonblocking intra-assignment delay preserves narrow pulses verbatim
    always @(in_sig) out_sig <= #5 in_sig;

    initial begin
        $monitor("t=%0t in=%b out=%b", $time, in_sig, out_sig);
        #10 in_sig = 1'b1;
        #2  in_sig = 1'b0; // propagates to out_sig at 15 ns..17 ns
        #10 $finish;
    end
endmodule
