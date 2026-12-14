module continue_demo;
    function automatic int sum_positive(input int items[]);
        int total = 0;
        foreach (items[index]) begin
            if (items[index] < 0) begin
                continue;
            end
            total += items[index];
        end
        return total;
    endfunction

    initial begin
        $display("%0d", sum_positive('{3, -1, 4, -2, 5}));
        $display("%0d", sum_positive('{-5, -1}));
    end
endmodule
