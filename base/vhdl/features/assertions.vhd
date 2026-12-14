package assertions_demo is
    function positive_ratio(numerator, denominator : integer) return integer;
end package assertions_demo;

package body assertions_demo is
    function positive_ratio(numerator, denominator : integer) return integer is
    begin
        assert denominator > 0
            report "denominator must be positive"
            severity failure;
        return numerator / denominator;
    end function positive_ratio;
end package body assertions_demo;
