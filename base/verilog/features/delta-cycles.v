`timescale 1ns/1ps
module delta_cycle_demo;
    reg a = 1'b0;
    reg b = 1'b0;
    reg c = 1'b0;

    always @(a) b <= a;
    always @(b) c <= b;

    initial begin
        $monitor("t=%0t a=%b b=%b c=%b", $time, a, b, c);
        #10 a <= 1'b1;
        #1  $finish;
    end
endmodule
