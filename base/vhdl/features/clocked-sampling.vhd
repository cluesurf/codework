library ieee;
use ieee.std_logic_1164.all;

entity clocked_sampling is
    port (
        clk         : in  std_logic;
        mask        : in  boolean;
        data_in     : in  integer;
        sampled_out : out integer := 0
    );
end entity clocked_sampling;

architecture rtl of clocked_sampling is
    signal held : integer := 0;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if mask then
                held <= data_in;
            end if;
        end if;
    end process;

    sampled_out <= held;
end architecture rtl;
