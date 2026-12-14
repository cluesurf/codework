package compile_time_demo is
    pure function factorial(n : natural) return positive;
    -- Computed during analysis and elaboration with zero runtime loop hardware.
    constant FACT_6 : positive;
end package compile_time_demo;

package body compile_time_demo is
    pure function factorial(n : natural) return positive is
        variable acc : positive := 1;
    begin
        for i in 2 to n loop
            acc := acc * i;
        end loop;
        return acc;
    end function factorial;

    constant FACT_6 : positive := factorial(6);
end package body compile_time_demo;
