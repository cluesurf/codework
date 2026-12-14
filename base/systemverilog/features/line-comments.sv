module line_comments;
    // Double an integer by multiplying by two.
    function automatic int double_value(int n);
        return 2 * n; // multiply input by 2
    endfunction

    initial begin
        $display("%0d", double_value(6));
        $display("%0d", double_value(-3));
    end
endmodule
