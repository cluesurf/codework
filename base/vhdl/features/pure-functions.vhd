package pure_functions_demo is
    -- `pure` statically rejects shared-variable mutation and file I/O.
    pure function square_sum(a, b : integer) return integer;
    constant result_3_4 : integer;
end package pure_functions_demo;

package body pure_functions_demo is
    pure function square_sum(a, b : integer) return integer is
    begin
        return a * a + b * b;
    end function square_sum;

    constant result_3_4 : integer := square_sum(3, 4);
end package body pure_functions_demo;
