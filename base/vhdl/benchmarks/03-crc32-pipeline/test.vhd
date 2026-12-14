library ieee;
use ieee.std_logic_1164.all;

entity testbench is
end entity testbench;

architecture sim of testbench is
    type byte_vector_t is array (0 to 8) of std_logic_vector(7 downto 0);
    constant CHECK_BYTES : byte_vector_t := (
        x"31", x"32", x"33", x"34", x"35", x"36", x"37", x"38", x"39"
    );

    signal clock     : std_logic := '0';
    signal reset     : std_logic := '1';
    signal valid     : std_logic := '0';
    signal data_byte : std_logic_vector(7 downto 0) := (others => '0');
    signal crc_out   : std_logic_vector(31 downto 0);
    signal done      : boolean := false;
begin
    clock_gen : process
    begin
        while not done loop
            clock <= '0';
            wait for 5 ns;
            clock <= '1';
            wait for 5 ns;
        end loop;
        wait;
    end process;

    dut : entity work.crc32_pipeline
        port map (
            clock     => clock,
            reset     => reset,
            valid     => valid,
            data_byte => data_byte,
            crc_out   => crc_out
        );

    stimulus : process
    begin
        wait until rising_edge(clock);
        wait until rising_edge(clock);
        reset <= '0';
        wait for 1 ns;

        for i in 0 to 8 loop
            valid     <= '1';
            data_byte <= CHECK_BYTES(i);
            wait until rising_edge(clock);
            wait for 1 ns;
        end loop;

        valid     <= '0';
        data_byte <= x"FF";
        wait until rising_edge(clock);
        wait for 1 ns;

        assert crc_out = x"CBF43926"
            report "CRC-32 mismatch for 123456789"
            severity failure;

        report "PASS crc32=cbf43926";
        done <= true;
        wait;
    end process;
end architecture sim;
