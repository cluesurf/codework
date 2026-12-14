package stats is
    function min_val(a, b : integer) return integer;
    function max_val(a, b : integer) return integer;
    function abs_val(x : integer) return integer;
end package stats;

package body stats is
    function min_val(a, b : integer) return integer is
    begin
        if a < b then return a; else return b; end if;
    end function min_val;

    function max_val(a, b : integer) return integer is
    begin
        if a > b then return a; else return b; end if;
    end function max_val;

    function abs_val(x : integer) return integer is
    begin
        if x < 0 then return -x; else return x; end if;
    end function abs_val;
end package body stats;

use work.stats.min_val;
use work.stats.max_val;

package selective_imports_usage is
    constant low_num  : integer := min_val(3, 7);
    constant high_num : integer := max_val(3, 7);
    -- Referencing `abs_val(-3)` here is an undeclared-identifier error.
end package selective_imports_usage;
