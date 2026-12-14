module assertions;
    function automatic int positive_ratio(int numerator, int denominator);
        assert (denominator > 0)
            else $fatal(1, "denominator must be positive");
        return numerator / denominator;
    endfunction

    initial begin
        $display("positive_ratio(10, 2) = %0d", positive_ratio(10, 2));
        // Calling positive_ratio(10, 0) triggers the immediate assertion failure.
    end
endmodule
