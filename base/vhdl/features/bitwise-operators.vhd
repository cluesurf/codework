library ieee;
use ieee.numeric_std.all;

package bitwise_operators_demo is
    constant mask_a   : unsigned(3 downto 0) := "1100";
    constant mask_b   : unsigned(3 downto 0) := "1010";
    constant bit_and  : unsigned(3 downto 0) := mask_a and mask_b; -- 1000 (8)
    constant bit_or   : unsigned(3 downto 0) := mask_a or mask_b;  -- 1110 (14)
    constant bit_xor  : unsigned(3 downto 0) := mask_a xor mask_b; -- 0110 (6)
    constant bit_not  : unsigned(3 downto 0) := not mask_a;        -- 0011 (3)
end package bitwise_operators_demo;
