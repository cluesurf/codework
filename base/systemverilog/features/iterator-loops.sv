module iterator_loops;
    function automatic int total_chars(input string words[]);
        int total = 0;
        foreach (words[index]) begin
            total += words[index].len();
        end
        return total;
    endfunction

    initial begin
        $display("%0d", total_chars('{"ant", "bear", "cat"}));
        $display("%0d", total_chars('{}));
    end
endmodule
