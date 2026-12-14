package distinct_wrappers_demo is
    type celsius is range -273.15 to 1.0e6;
    type fahrenheit is range -459.67 to 1.0e6;

    function is_boiling(temp : celsius) return boolean;
    constant water_boils : boolean;
    -- is_boiling(fahrenheit'(100.0)) and is_boiling(real'(100.0)) fail at compile time.
end package distinct_wrappers_demo;

package body distinct_wrappers_demo is
    function is_boiling(temp : celsius) return boolean is
    begin
        return temp >= 100.0;
    end function is_boiling;

    constant water_boils : boolean := is_boiling(celsius'(100.0));
end package body distinct_wrappers_demo;
