module floating_point_numbers;
    function automatic real circle_area(real radius);
        return 3.141592653589793 * radius * radius;
    endfunction

    initial begin
        automatic real zero = 0.0;
        automatic real area = circle_area(2.5);
        automatic real infinity = 1.0 / zero;
        automatic real not_a_number = zero / zero;
        automatic bit is_nan = (not_a_number != not_a_number);
        $display("area=%0.15f inf=%f is_nan=%0b", area, infinity, is_nan);
    end
endmodule
