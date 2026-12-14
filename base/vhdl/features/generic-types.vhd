package list_ops is
    generic (
        type element_t
    );
    type element_array is array (natural range <>) of element_t;
    function first_or_default(items : element_array; fallback : element_t) return element_t;
end package list_ops;

package body list_ops is
    function first_or_default(items : element_array; fallback : element_t) return element_t is
    begin
        if items'length > 0 then
            return items(items'left);
        else
            return fallback;
        end if;
    end function first_or_default;
end package body list_ops;

package generic_types_usage is
    package int_ops is new work.list_ops generic map (element_t => integer);
    subtype word4 is string(1 to 4);
    package str_ops is new work.list_ops generic map (element_t => word4);

    constant first_int   : integer := int_ops.first_or_default(int_ops.element_array'(10, 20), 0);
    constant empty_words : str_ops.element_array(1 to 0) := (others => "    ");
    constant first_word  : word4   := str_ops.first_or_default(empty_words, "none");
end package generic_types_usage;
