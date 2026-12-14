package custom_lower_bounds_demo is
    type temp_array is array (-2 to 2) of integer;
    constant temps : temp_array := (-10, -5, 0, 5, 10);
    function sum_extremes return integer;
    constant extremes_sum : integer;
end package custom_lower_bounds_demo;

package body custom_lower_bounds_demo is
    function sum_extremes return integer is
    begin
        return temps(-2) + temps(2);
    end function sum_extremes;

    constant extremes_sum : integer := sum_extremes;
end package body custom_lower_bounds_demo;
