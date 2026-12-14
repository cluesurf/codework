package array_bounds_demo is
    type int3_array is array (0 to 2) of integer;
    function read_at(nums : int3_array; index : integer) return integer;
    constant valid_read : integer;
end package array_bounds_demo;

package body array_bounds_demo is
    function read_at(nums : int3_array; index : integer) return integer is
    begin
        -- Calling read_at(nums, 5) raises a runtime index bounds error.
        return nums(index);
    end function read_at;

    constant valid_read : integer := read_at(int3_array'(10, 20, 30), 2);
end package body array_bounds_demo;
