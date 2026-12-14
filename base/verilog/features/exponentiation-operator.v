module power_demo;
    integer right_grouped;
    integer left_grouped;
    integer neg_base;

    initial begin
        right_grouped = 2 ** (3 ** 2); // 512
        left_grouped  = 2 ** 3 ** 2;   // 64 (Verilog ** is left-associative)
        neg_base      = -2 ** 2;       // 4  (unary - binds tighter than **)
        $display("%0d %0d %0d", right_grouped, left_grouped, neg_base);
    end
endmodule
