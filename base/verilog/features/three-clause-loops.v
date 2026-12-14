module powers_of_two;
    integer x;
    integer total;

    initial begin
        total = 0;
        for (x = 1; x < 100; x = x * 2) begin
            total = total + x;
        end
        $display("%0d", total); // 127
    end
endmodule
