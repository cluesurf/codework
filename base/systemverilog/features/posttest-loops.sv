module posttest_loops;
    function automatic int count_digits(int value);
        int digits = 0;
        do begin
            digits++;
            value /= 10;
        end while (value != 0);
        return digits;
    endfunction

    initial begin
        $display("%0d", count_digits(0));
        $display("%0d", count_digits(4096));
    end
endmodule
