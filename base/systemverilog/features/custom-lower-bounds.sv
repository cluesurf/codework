module custom_lower_bounds;
    initial begin
        automatic int temps[-2:2] = '{-10, -5, 0, 5, 10};
        automatic int sum_extremes = temps[-2] + temps[2];
        $display("low=%0d sum=%0d", temps[-2], sum_extremes);
    end
endmodule
