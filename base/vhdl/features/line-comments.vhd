package line_comments_demo is
    -- Doubles the input integer and returns the scaled value.
    function double_value(n : integer) return integer;
end package line_comments_demo;

package body line_comments_demo is
    -- Multiplies the supplied integer argument by 2.
    function double_value(n : integer) return integer is
    begin
        return 2 * n; -- multiply input by 2
    end function double_value;
end package body line_comments_demo;
