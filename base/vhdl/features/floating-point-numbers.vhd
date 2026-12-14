library ieee;
use ieee.float_pkg.all;

package floating_point_demo is
    function circle_area(radius : real) return real;
    constant area_2_5 : real;

    -- IEEE-754 float64 supports Infinity and NaN semantics directly.
    constant pos_infinity : float64 := to_float(1.0, 11, 52) / to_float(0.0, 11, 52);
    constant indet_nan    : float64 := to_float(0.0, 11, 52) / to_float(0.0, 11, 52);
    constant nan_detected : boolean := isnan(indet_nan);
end package floating_point_demo;

package body floating_point_demo is
    function circle_area(radius : real) return real is
    begin
        return 3.141592653589793 * radius * radius;
    end function circle_area;

    constant area_2_5 : real := circle_area(2.5);
end package body floating_point_demo;
