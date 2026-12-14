package ranges_demo is
    function sum_even_range(start_val, stop_val, step_val : integer) return integer;
    constant total_even : integer;
end package ranges_demo;

package body ranges_demo is
    function sum_even_range(start_val, stop_val, step_val : integer) return integer is
        variable total : integer := 0;
    begin
        for n in start_val to stop_val loop
            next when ((n - start_val) mod step_val) /= 0;
            total := total + n;
        end loop;
        return total;
    end function sum_even_range;

    constant total_even : integer := sum_even_range(2, 10, 2);
end package body ranges_demo;
