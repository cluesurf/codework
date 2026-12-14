module ranges;
    function automatic int sum_even_range(int start_value, int end_value, int step);
        int total = 0;
        for (int value = start_value; value inside {[start_value:end_value]}; value += step) begin
            total += value;
        end
        return total;
    endfunction

    initial begin
        $display("%0d", sum_even_range(2, 10, 2));
    end
endmodule
