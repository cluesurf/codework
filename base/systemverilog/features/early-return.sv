module early_return;
    function automatic int first_even(input int numbers[]);
        foreach (numbers[index]) begin
            if ((numbers[index] % 2) == 0) begin
                return numbers[index];
            end
        end
        return -1;
    endfunction

    initial begin
        $display("%0d", first_even('{1, 3, 8, 10}));
        $display("%0d", first_even('{1, 3, 5}));
    end
endmodule
