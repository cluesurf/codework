package lexical_scope_demo is
    constant base : integer := 10;
    function add_base(x : integer) return integer;
    function call_with_local_shadow return integer;
end package lexical_scope_demo;

package body lexical_scope_demo is
    function add_base(x : integer) return integer is
    begin
        return x + base;
    end function add_base;

    function call_with_local_shadow return integer is
        variable base : integer := 100;
    begin
        -- Resolves `base` inside add_base to 10 rather than caller's local 100.
        return add_base(5);
    end function call_with_local_shadow;
end package body lexical_scope_demo;
