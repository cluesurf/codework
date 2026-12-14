package counted_loops_demo is
    function sum_squares(low, high : integer) return integer;
    constant sum_1_to_5 : integer;
    constant sum_1_to_3 : integer;
end package counted_loops_demo;

package body counted_loops_demo is
    function sum_squares(low, high : integer) return integer is
        variable total : integer := 0;
    begin
        for i in low to high loop
            total := total + i * i;
        end loop;
        return total;
    end function sum_squares;

    constant sum_1_to_5 : integer := sum_squares(1, 5);
    constant sum_1_to_3 : integer := sum_squares(1, 3);
end package body counted_loops_demo;
