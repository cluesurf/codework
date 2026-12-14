library ieee;
use ieee.math_real.all;

package nested_functions_demo is
    function hypotenuse(width, height : real) return real;
    constant right_3_4  : real;
    constant right_5_12 : real;
end package nested_functions_demo;

package body nested_functions_demo is
    function hypotenuse(width, height : real) return real is
        function square(value : real) return real is
        begin
            return value * value;
        end function square;
    begin
        return sqrt(square(width) + square(height));
    end function hypotenuse;

    constant right_3_4  : real := hypotenuse(3.0, 4.0);
    constant right_5_12 : real := hypotenuse(5.0, 12.0);
end package body nested_functions_demo;
