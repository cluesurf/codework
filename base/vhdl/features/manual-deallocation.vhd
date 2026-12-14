-- Workaround: VHDL access types support explicit heap allocation and deallocation.
package manual_deallocation_demo is
    type int_array is array (natural range <>) of integer;
    type int_array_ptr is access int_array;
    function sum_and_free return integer;
end package manual_deallocation_demo;

package body manual_deallocation_demo is
    function sum_and_free return integer is
        variable heap_buf : int_array_ptr := new int_array'(5, 10, 15, 20);
        variable total    : integer       := 0;
    begin
        for i in heap_buf.all'range loop
            total := total + heap_buf.all(i);
        end loop;
        -- Releases the allocated block and resets heap_buf to null.
        deallocate(heap_buf);
        assert heap_buf = null severity failure;
        return total;
    end function sum_and_free;
end package body manual_deallocation_demo;
