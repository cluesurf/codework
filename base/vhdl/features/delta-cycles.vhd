library ieee;
use ieee.std_logic_1164.all;

entity delta_cycles_demo is
end entity delta_cycles_demo;

architecture sim of delta_cycles_demo is
    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal c : std_logic := '0';
begin
    b <= a;
    c <= b;

    trace : process
    begin
        wait for 10 ns;
        a <= '1';
        wait for 0 ns; -- t = 10 ns, delta 0: (a, b, c) = ('1', '0', '0')
        assert a = '1' and b = '0' and c = '0' severity failure;
        wait for 0 ns; -- t = 10 ns, delta 1: (a, b, c) = ('1', '1', '0')
        assert a = '1' and b = '1' and c = '0' severity failure;
        wait for 0 ns; -- t = 10 ns, delta 2: (a, b, c) = ('1', '1', '1')
        assert a = '1' and b = '1' and c = '1' severity failure;
        wait;
    end process trace;
end architecture sim;
