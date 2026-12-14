library ieee;
use ieee.std_logic_1164.all;

entity shift_register is
    generic (
        STAGES : positive := 3;
        WIDTH  : positive := 8
    );
    port (
        clk      : in  std_logic;
        data_in  : in  std_logic_vector(WIDTH - 1 downto 0);
        data_out : out std_logic_vector(WIDTH - 1 downto 0)
    );
end entity shift_register;

architecture rtl of shift_register is
    type pipe_t is array (0 to STAGES) of std_logic_vector(WIDTH - 1 downto 0);
    signal chain : pipe_t := (others => (others => '0'));
begin
    chain(0) <= data_in;

    -- Elaborated at compile time into a flat chain of STAGES 8-bit flip-flops.
    stage_gen : for i in 0 to STAGES - 1 generate
        reg_proc : process (clk)
        begin
            if rising_edge(clk) then
                chain(i + 1) <= chain(i);
            end if;
        end process reg_proc;
    end generate stage_gen;

    data_out <= chain(STAGES);
end architecture rtl;
