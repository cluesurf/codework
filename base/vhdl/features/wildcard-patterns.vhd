package wildcard_patterns_demo is
    type int_triple is array (0 to 2) of integer;
    procedure unpack_triple(
        constant triple : in  int_triple;
        variable first  : out integer;
        variable second : out integer;
        variable third  : out integer
    );
    function middle(triple : int_triple) return integer;
end package wildcard_patterns_demo;

package body wildcard_patterns_demo is
    procedure unpack_triple(
        constant triple : in  int_triple;
        variable first  : out integer;
        variable second : out integer;
        variable third  : out integer
    ) is
    begin
        first  := triple(0);
        second := triple(1);
        third  := triple(2);
    end procedure unpack_triple;

    function middle(triple : int_triple) return integer is
        variable y : integer;
    begin
        -- `open` discards unused output slots without dummy bindings.
        unpack_triple(triple => triple, first => open, second => y, third => open);
        return y;
    end function middle;
end package body wildcard_patterns_demo;
