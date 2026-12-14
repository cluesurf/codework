module constant_declarations;
    localparam int MAX_RETRIES = 3;

    function automatic int total_attempts(int extra);
        return MAX_RETRIES + extra;
    endfunction

    initial begin
        $display("total_attempts(2) = %0d", total_attempts(2));
    end
endmodule
