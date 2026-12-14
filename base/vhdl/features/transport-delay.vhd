library ieee;
use ieee.std_logic_1164.all;

entity transport_delay_demo is
end entity transport_delay_demo;

architecture sim of transport_delay_demo is
    signal input_sig  : std_logic := '0';
    signal output_sig : std_logic := '0';
begin
    -- Transport delay preserves every pulse regardless of width.
    output_sig <= transport input_sig after 5 ns;

    stimulus : process
    begin
        wait for 10 ns;
        input_sig <= '1';
        wait for 2 ns;
        input_sig <= '0'; -- 2 ns pulse appears verbatim on output_sig at 15..17 ns
        wait for 4 ns;
        assert output_sig = '1' severity failure;
        wait for 2 ns;
        assert output_sig = '0' severity failure;
        wait;
    end process stimulus;
end architecture sim;
