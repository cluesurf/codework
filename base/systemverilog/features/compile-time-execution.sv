module compile_time_execution;
    function automatic int factorial(int n);
        int result = 1;
        for (int index = 2; index <= n; index++) begin
            result *= index;
        end
        return result;
    endfunction

    localparam int FACT_6 = factorial(6);

    initial begin
        $display("FACT_6 = %0d", FACT_6);
    end
endmodule
