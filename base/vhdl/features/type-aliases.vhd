package type_aliases_demo is
    type float_pair is array (0 to 1) of real;
    -- Unconstrained subtype acts as a transparent interchangeable alias.
    subtype point_2d is float_pair;

    function manhattan(p : point_2d) return real;
    constant dist : real;
end package type_aliases_demo;

package body type_aliases_demo is
    function manhattan(p : point_2d) return real is
    begin
        return abs(p(0)) + abs(p(1));
    end function manhattan;

    constant dist : real := manhattan(float_pair'(3.0, 4.0));
end package body type_aliases_demo;
