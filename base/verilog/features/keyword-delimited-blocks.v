module sign_classifier;
    function [63:0] classify_sign(input integer n);
        begin
            if (n > 0) begin
                classify_sign = "positive";
            end else if (n < 0) begin
                classify_sign = "negative";
            end else begin
                classify_sign = "zero";
            end
        end
    endfunction

    initial begin
        $display("%0s", classify_sign(7));
        $display("%0s", classify_sign(-3));
        $display("%0s", classify_sign(0));
    end
endmodule
