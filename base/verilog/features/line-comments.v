module math_helpers;
    // Returns twice the supplied integer value
    function integer double_value(input integer n);
        begin
            double_value = 2 * n; // multiply input by 2
        end
    endfunction

    initial begin
        $display("%0d", double_value(21)); // 42
    end
endmodule
