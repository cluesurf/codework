module vpi_libc_abs;
    // System function $c_abs registered via VPI vpi_register_systf -> libc abs()
    integer pos_a;
    integer pos_b;

    initial begin
        pos_a = $c_abs(-42);
        pos_b = $c_abs(17);
        $display("%0d %0d", pos_a, pos_b); // 42 17
    end
endmodule
