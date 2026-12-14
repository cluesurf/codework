library ieee;
use ieee.numeric_std.all;

package shift_operators_demo is
    constant left_shifted   : integer := to_integer(shift_left(to_signed(3, 32), 2));
    constant arith_right    : integer := to_integer(shift_right(to_signed(-16, 32), 2));
    constant logical_right  : integer := to_integer(shift_right(unsigned(to_signed(-16, 32)), 2));
end package shift_operators_demo;
