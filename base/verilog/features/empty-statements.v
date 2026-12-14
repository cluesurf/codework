module sum_nonzero_demo;
    integer items [0:4];
    integer i;
    integer total;

    initial begin
        items[0] = 4; items[1] = 0; items[2] = 7; items[3] = 0; items[4] = 9;
        total = 0;
        for (i = 0; i < 5; i = i + 1) begin
            if (items[i] == 0)
                ; // explicit empty statement
            else
                total = total + items[i];
        end
        $display("%0d", total); // 20
    end
endmodule
