module compile_time_table;
    // Constant function evaluated at elaboration time
    function integer factorial(input integer n);
        integer i;
        begin
            factorial = 1;
            for (i = 2; i <= n; i = i + 1)
                factorial = factorial * i;
        end
    endfunction

    localparam integer FACT_6 = factorial(6);

    initial begin
        $display("%0d", FACT_6); // 720
    end
endmodule
