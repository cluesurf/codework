module float_demo;
    function real circle_area(input real radius);
        begin
            circle_area = 3.141592653589793 * radius * radius;
        end
    endfunction

    real area, inf_val, nan_val;
    initial begin
        area    = circle_area(2.5);
        inf_val = 1.0 / 0.0;
        nan_val = 0.0 / 0.0;
        $display("area=%0.6f inf=%f nan_eq=%0b", area, inf_val, (nan_val == nan_val));
    end
endmodule
