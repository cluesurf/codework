module custom_bounds_demo;
    integer temps [-2:2];
    integer sum;

    initial begin
        temps[-2] = -10;
        temps[-1] = -5;
        temps[0]  = 0;
        temps[1]  = 5;
        temps[2]  = 10;
        sum       = temps[-2] + temps[2];
        $display("%0d", sum); // 0
    end
endmodule
