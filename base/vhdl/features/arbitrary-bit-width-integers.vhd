library ieee;
use ieee.numeric_std.all;

package arbitrary_width_demo is
    subtype u5 is unsigned(4 downto 0);
    subtype i12 is signed(11 downto 0);

    constant sum_u5      : u5  := to_unsigned(12, 5) + to_unsigned(7, 5);
    constant sum_i12     : i12 := to_signed(1000, 12) + to_signed(1000, 12);
    -- Adding 1 to 5-bit max (31) wraps modulo 32 to 0 on u5.
    constant wrapped_u5  : u5  := to_unsigned(31, 5) + to_unsigned(1, 5);
end package arbitrary_width_demo;
