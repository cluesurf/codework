`timescale 1ns/1ps

module delta_cycles;
    logic a = 1'b0;
    logic b = 1'b0;
    logic c = 1'b0;

    always @(a) b <= a;
    always @(b) c <= b;

    initial begin
        #10;
        a = 1'b1;
        $display("t=%0t delta0 (%0b, %0b, %0b)", $time, a, b, c);
        @(b);
        $display("t=%0t delta1 (%0b, %0b, %0b)", $time, a, b, c);
        @(c);
        $display("t=%0t delta2 (%0b, %0b, %0b)", $time, a, b, c);
    end
endmodule
