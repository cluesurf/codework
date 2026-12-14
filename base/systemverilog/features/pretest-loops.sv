module pretest_loops;
    function automatic int halvings(int value);
        int count = 0;
        while (value > 1) begin
            value /= 2;
            count++;
        end
        return count;
    endfunction

    initial begin
        $display("%0d", halvings(16));
        $display("%0d", halvings(1));
    end
endmodule
