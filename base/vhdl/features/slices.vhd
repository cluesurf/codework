package slices_demo is
    type int_array is array (natural range <>) of integer;
    function sum_slice(values : int_array) return integer;
    constant items      : int_array(0 to 4) := (10, 20, 30, 40, 50);
    -- Inclusive slice 1 to 3 selects (20, 30, 40) without copying.
    constant middle_sum : integer;
end package slices_demo;

package body slices_demo is
    function sum_slice(values : int_array) return integer is
        variable total : integer := 0;
    begin
        for i in values'range loop
            total := total + values(i);
        end loop;
        return total;
    end function sum_slice;

    constant middle_sum : integer := sum_slice(items(1 to 3));
end package body slices_demo;
