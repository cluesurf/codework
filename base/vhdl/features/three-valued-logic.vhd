library ieee;
use ieee.std_logic_1164.all;

package three_valued_logic_demo is
    -- '1' = true, '0' = false, 'X' = unknown.
    constant eq_unknown : std_logic := ('X' ?= 'X');     -- 'X'
    constant and_false  : std_logic := ('X' and '0');    -- '0'
    constant or_true    : std_logic := ('X' or '1');     -- '1'

    type bonus_row is record
        bonus_known : boolean;
        bonus       : integer;
    end record bonus_row;

    function matches_not_ten(row : bonus_row) return boolean;
end package three_valued_logic_demo;

package body three_valued_logic_demo is
    function matches_not_ten(row : bonus_row) return boolean is
        variable predicate : std_logic;
    begin
        if not row.bonus_known then
            predicate := 'X';
        elsif row.bonus /= 10 then
            predicate := '1';
        else
            predicate := '0';
        end if;
        -- Filtering keeps only definite '1' rows and excludes unknown 'X' rows.
        return predicate = '1';
    end function matches_not_ten;
end package body three_valued_logic_demo;
