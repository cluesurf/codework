package early_return_demo is
    type int_array is array (natural range <>) of integer;
    function first_even(nums : int_array) return integer;
    constant found_val   : integer;
    constant missing_val : integer;
end package early_return_demo;

package body early_return_demo is
    function first_even(nums : int_array) return integer is
    begin
        for i in nums'range loop
            if (nums(i) mod 2) = 0 then
                return nums(i);
            end if;
        end loop;
        return -1;
    end function first_even;

    constant found_val   : integer := first_even(int_array'(1, 3, 8, 10));
    constant missing_val : integer := first_even(int_array'(1, 3, 5));
end package body early_return_demo;
