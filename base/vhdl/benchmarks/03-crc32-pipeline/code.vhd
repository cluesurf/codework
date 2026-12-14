library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity crc32_pipeline is
    port (
        clock     : in  std_logic;
        reset     : in  std_logic;
        valid     : in  std_logic;
        data_byte : in  std_logic_vector(7 downto 0);
        crc_out   : out std_logic_vector(31 downto 0)
    );
end entity crc32_pipeline;

architecture rtl of crc32_pipeline is
    constant POLY_REFLECTED : std_logic_vector(31 downto 0) := x"EDB88320";
    signal crc_state : std_logic_vector(31 downto 0) := x"FFFFFFFF";

    function crc32_step (
        current_state : std_logic_vector(31 downto 0);
        byte_in       : std_logic_vector(7 downto 0)
    ) return std_logic_vector is
        variable next_state : std_logic_vector(31 downto 0);
    begin
        next_state := current_state xor (x"000000" & byte_in);
        for bit_index in 0 to 7 loop
            if next_state(0) = '1' then
                next_state := ('0' & next_state(31 downto 1)) xor POLY_REFLECTED;
            else
                next_state := '0' & next_state(31 downto 1);
            end if;
        end loop;
        return next_state;
    end function;
begin
    process (clock)
    begin
        if rising_edge(clock) then
            if reset = '1' then
                crc_state <= x"FFFFFFFF";
            elsif valid = '1' then
                crc_state <= crc32_step(crc_state, data_byte);
            end if;
        end if;
    end process;

    crc_out <= not crc_state;
end architecture rtl;
