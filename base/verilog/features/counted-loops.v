module sum_of_squares;
    integer i;
    integer total;

    initial begin
        total = 0;
        for (i = 1; i <= 5; i = i + 1) begin
            total = total + (i * i);
        end
        $display("%0d", total); // 55
    end
endmodule
