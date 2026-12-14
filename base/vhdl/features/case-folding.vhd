package case_folding_demo is
    function run_counter return integer;
end package case_folding_demo;

package body case_folding_demo is
    function run_counter return integer is
        variable TotalCount : integer := 0;
    begin
        -- VHDL identifiers are case-insensitive across all references.
        totalcount := totalcount + 1;
        TotalCount := TotalCount + 1;
        return TOTALCOUNT;
    end function run_counter;
end package body case_folding_demo;
