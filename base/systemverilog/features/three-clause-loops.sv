module three_clause_loops;
    function automatic int sum_powers_below(int limit);
        int total = 0;
        for (int x = 1; x < limit; x *= 2) begin
            total += x;
        end
        return total;
    endfunction

    initial begin
        $display("%0d", sum_powers_below(100));
        $display("%0d", sum_powers_below(10));
    end
endmodule
