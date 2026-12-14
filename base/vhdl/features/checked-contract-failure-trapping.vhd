package checked_bounds_demo is
    type int3_array is array (0 to 2) of integer;
    function read_element(items : int3_array; index : integer) return integer;
    constant valid_item : integer;
end package checked_bounds_demo;

package body checked_bounds_demo is
    function read_element(items : int3_array; index : integer) return integer is
    begin
        -- Indexing with 5 deterministically traps with a VHDL bounds-check failure.
        return items(index);
    end function read_element;

    constant valid_item : integer := read_element(int3_array'(10, 20, 30), 1);
end package body checked_bounds_demo;
