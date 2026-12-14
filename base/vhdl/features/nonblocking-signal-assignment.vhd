library ieee;
use ieee.std_logic_1164.all;

entity register_swap is
    port (
        clk   : in  std_logic;
        a_out : out integer;
        b_out : out integer
    );
end entity register_swap;

architecture rtl of register_swap is
    signal a : integer := 1;
    signal b : integer := 2;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            -- Signal assignments evaluate both RHS values before updating.
            a <= b;
            b <= a;
        end if;
    end process;

    a_out <= a;
    b_out <= b;
end architecture rtl;
