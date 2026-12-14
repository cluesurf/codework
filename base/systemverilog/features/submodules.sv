module math;
    function automatic int square(int x);
        return x * x;
    endfunction

    // Ported nested module is not implicitly instantiated when math is used.
    module test (input logic run_enable);
        initial begin
            if (run_enable) begin
                assert (square(5) == 25) else $fatal(1, "square(5) failed");
                $display("math.test passed");
            end
        end
    endmodule
endmodule

module submodules;
    math math_unit();

    initial begin
        $display("math.square(5) = %0d", math_unit.square(5));
    end
endmodule
