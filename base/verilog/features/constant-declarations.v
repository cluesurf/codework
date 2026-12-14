module retry_policy;
    localparam integer MAX_RETRIES = 3;

    function integer total_attempts(input integer extra);
        begin
            total_attempts = MAX_RETRIES + extra;
        end
    endfunction

    initial begin
        $display("%0d", total_attempts(2)); // 5
    end
endmodule
