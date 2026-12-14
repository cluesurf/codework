library ieee;
use ieee.std_logic_1164.all;

entity synchronous_instants_demo is
    port (
        clk   : in  std_logic;
        ready : out std_logic;
        done  : out std_logic
    );
end entity synchronous_instants_demo;

architecture rtl of synchronous_instants_demo is
    signal ready_int : std_logic := '0';
    signal done_int  : std_logic := '0';
begin
    -- Branch A emits ready on the clock tick.
    branch_a : process (clk)
    begin
        if rising_edge(clk) then
            ready_int <= '1';
        end if;
    end process branch_a;

    -- Branch B reacts to ready in the same logical tick via zero-time delta propagation.
    done_int <= '1' when ready_int = '1' else '0';
    ready    <= ready_int;
    done     <= done_int;
end architecture rtl;
