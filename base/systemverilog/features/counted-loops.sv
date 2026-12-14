module counted_loops;
    function automatic int sum_squares(int low, int high);
        int total = 0;
        for (int index = low; index <= high; index += 1) begin
            total += index * index;
        end
        return total;
    endfunction

    initial begin
        $display("%0d", sum_squares(1, 5));
        $display("%0d", sum_squares(1, 3));
    end
endmodule
