module short_circuit_logic;
    int probe_count = 0;

    function automatic bit probe_side_effect();
        probe_count++;
        return 1'b1;
    endfunction

    function automatic bit safe_divides(int divisor, int dividend);
        return (divisor != 0) && ((dividend % divisor) == 0);
    endfunction

    initial begin
        automatic bit zero_check = safe_divides(0, 10);
        automatic bit skipped = 1'b1 || probe_side_effect();
        $display("safe_divides=%0b skipped=%0b probe_count=%0d",
                 zero_check, skipped, probe_count);
    end
endmodule
