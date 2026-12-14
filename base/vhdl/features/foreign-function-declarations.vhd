package c_interop is
    function c_abs(value : integer) return integer;
    attribute foreign of c_abs : function is "VHPIDIRECT abs";
end package c_interop;

package body c_interop is
    function c_abs(value : integer) return integer is
    begin
        assert false report "foreign C symbol abs not linked" severity failure;
        return 0;
    end function c_abs;
end package body c_interop;

package c_interop_usage is
    constant abs_neg42 : integer := work.c_interop.c_abs(-42);
    constant abs_pos17 : integer := work.c_interop.c_abs(17);
end package c_interop_usage;
