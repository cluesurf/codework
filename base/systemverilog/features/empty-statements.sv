module empty_statements;
    function automatic int sum_non_zero(input int items[]);
        int total = 0;
        foreach (items[index]) begin
            if (items[index] == 0)
                ;
            else
                total += items[index];
        end
        return total;
    endfunction

    initial begin
        $display("%0d", sum_non_zero('{0, 4, 0, 6}));
        $display("%0d", sum_non_zero('{0, 0}));
    end
endmodule
