module short_circuit_demo;
    integer probe_count = 0;

    function reg safe_divides(input integer divisor, input integer dividend);
        begin
            safe_divides = (divisor != 0) && ((dividend % divisor) == 0);
        end
    endfunction

    function reg probe_side_effect(input reg dummy);
        begin
            probe_count       = probe_count + 1;
            probe_side_effect = 1'b1;
        end
    endfunction

    reg a, b;
    initial begin
        a = safe_divides(0, 10);
        b = 1'b1 || probe_side_effect(1'b0);
        $display("a=%0b b=%0b probes=%0d", a, b, probe_count); // 0, 1, 0
    end
endmodule
