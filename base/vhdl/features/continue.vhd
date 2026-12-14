package continue_demo is
    type int_array is array (natural range <>) of integer;
    function sum_positive(items : int_array) return integer;
    constant sample_sum : integer;
end package continue_demo;

package body continue_demo is
    function sum_positive(items : int_array) return integer is
        variable total : integer := 0;
    begin
        for i in items'range loop
            next when items(i) < 0;
            total := total + items(i);
        end loop;
        return total;
    end function sum_positive;

    constant sample_sum : integer := sum_positive(int_array'(3, -1, 4, -2, 5));
end package body continue_demo;
