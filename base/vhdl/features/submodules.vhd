package math is
    function square(x : integer) return integer;

    package test is
        procedure run_checks;
    end package test;
end package math;

package body math is
    function square(x : integer) return integer is
    begin
        return x * x;
    end function square;

    package body test is
        procedure run_checks is
        begin
            assert square(5) = 25
                report "square(5) failed"
                severity failure;
        end procedure run_checks;
    end package body test;
end package body math;
