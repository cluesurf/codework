package keyword_blocks_demo is
    function classify_sign(n : integer) return string;
end package keyword_blocks_demo;

package body keyword_blocks_demo is
    function classify_sign(n : integer) return string is
    begin
        if n > 0 then
            return "positive";
        elsif n < 0 then
            return "negative";
        else
            return "zero";
        end if;
    end function classify_sign;
end package body keyword_blocks_demo;
