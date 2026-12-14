module keyword_delimited_blocks;
    function automatic string classify_sign(int n);
        if (n > 0) begin
            return "positive";
        end else if (n < 0) begin
            return "negative";
        end else begin
            return "zero";
        end
    endfunction

    initial begin
        $display("%s", classify_sign(5));
        $display("%s", classify_sign(-2));
        $display("%s", classify_sign(0));
    end
endmodule
