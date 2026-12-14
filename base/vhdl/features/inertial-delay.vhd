library ieee;
use ieee.std_logic_1164.all;

entity inertial_delay_demo is
end entity inertial_delay_demo;

architecture sim of inertial_delay_demo is
    signal input_sig  : std_logic := '0';
    signal output_sig : std_logic := '0';
begin
    -- Default signal assignment delay is inertial (5 ns rejection threshold).
    output_sig <= input_sig after 5 ns;

    stimulus : process
    begin
        wait for 10 ns;
        input_sig <= '1';
        wait for 2 ns;
        input_sig <= '0'; -- 2 ns glitch is suppressed by 5 ns inertial delay
        wait for 8 ns;
        input_sig <= '1'; -- 10 ns pulse propagates to output_sig at t = 25 ns
        wait for 10 ns;
        input_sig <= '0';
        wait;
    end process stimulus;
end architecture sim;
