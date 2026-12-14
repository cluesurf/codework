module halvings_demo;
    function integer halvings(input integer n);
        integer steps;
        begin
            steps = 0;
            while (n > 1) begin
                n     = n >> 1;
                steps = steps + 1;
            end
            halvings = steps;
        end
    endfunction

    initial begin
        $display("h(1)=%0d h(16)=%0d", halvings(1), halvings(16)); // 0, 4
    end
endmodule
