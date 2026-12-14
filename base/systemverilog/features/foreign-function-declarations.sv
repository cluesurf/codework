module foreign_function_declarations;
    import "DPI-C" pure abs = function int c_abs(input int value);

    initial begin
        $display("c_abs(-42)=%0d c_abs(17)=%0d", c_abs(-42), c_abs(17));
    end
endmodule
