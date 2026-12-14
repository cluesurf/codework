package constant_declarations_demo is
    constant MAX_RETRIES : integer := 3;
    function total_attempts(extra : integer) return integer;
    constant sample_attempts : integer;
end package constant_declarations_demo;

package body constant_declarations_demo is
    function total_attempts(extra : integer) return integer is
    begin
        return MAX_RETRIES + extra;
    end function total_attempts;

    constant sample_attempts : integer := total_attempts(2);
end package body constant_declarations_demo;
