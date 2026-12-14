library ieee;
use ieee.std_logic_1164.all;

entity handshake_monitor is
    port (
        clk : in std_logic;
        req : in std_logic;
        ack : in std_logic
    );
end entity handshake_monitor;

architecture psl_check of handshake_monitor is
    -- Embedded IEEE 1076-2008 PSL temporal assertion.
    default clock is rising_edge(clk);
begin
    assert always (req = '1' -> next[2] (ack = '1'))
        report "ack did not rise 2 cycles after req";
end architecture psl_check;
