package empty_statements_demo is
    type int_array is array (natural range <>) of integer;
    function sum_non_zero(items : int_array) return integer;
end package empty_statements_demo;

package body empty_statements_demo is
    function sum_non_zero(items : int_array) return integer is
        variable total : integer := 0;
    begin
        for i in items'range loop
            if items(i) = 0 then
                null;
            else
                total := total + items(i);
            end if;
        end loop;
        return total;
    end function sum_non_zero;
end package body empty_statements_demo;
