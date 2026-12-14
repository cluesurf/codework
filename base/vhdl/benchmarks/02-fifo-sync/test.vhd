library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity testbench is
end entity testbench;

architecture sim of testbench is
    constant DATA_WIDTH : positive := 32;
    constant DEPTH_LOG2 : positive := 3;
    constant DEPTH      : positive := 2 ** DEPTH_LOG2;

    signal clock      : std_logic := '0';
    signal reset      : std_logic := '1';
    signal push       : std_logic := '0';
    signal write_data : std_logic_vector(DATA_WIDTH - 1 downto 0) := (others => '0');
    signal pop        : std_logic := '0';
    signal read_data  : std_logic_vector(DATA_WIDTH - 1 downto 0);
    signal full       : std_logic;
    signal empty      : std_logic;
    signal occupancy  : unsigned(DEPTH_LOG2 downto 0);
    signal done       : boolean := false;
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

    dut : entity work.fifo_sync
        generic map (
            DATA_WIDTH => DATA_WIDTH,
            DEPTH_LOG2 => DEPTH_LOG2
        )
        port map (
            clock      => clock,
            reset      => reset,
            push       => push,
            write_data => write_data,
            pop        => pop,
            read_data  => read_data,
            full       => full,
            empty      => empty,
            occupancy  => occupancy
        );

    stimulus : process
        variable expected_word : std_logic_vector(31 downto 0);
    begin
        wait until rising_edge(clock);
        wait until rising_edge(clock);
        reset <= '0';
        wait for 1 ns;
        assert empty = '1' and full = '0' and occupancy = 0
            report "Expected empty FIFO after reset"
            severity failure;

        for i in 0 to DEPTH - 1 loop
            push       <= '1';
            write_data <= std_logic_vector(to_unsigned(16#30000000# + i, 32));
            wait until rising_edge(clock);
            wait for 1 ns;
        end loop;
        push <= '0';
        assert full = '1' and empty = '0' and to_integer(occupancy) = DEPTH
            report "Expected full FIFO"
            severity failure;

        push       <= '1';
        write_data <= x"BAD00000";
        wait until rising_edge(clock);
        wait for 1 ns;
        push <= '0';
        assert to_integer(occupancy) = DEPTH
            report "Push while full altered occupancy"
            severity failure;

        for i in 0 to DEPTH - 1 loop
            pop <= '1';
            wait until rising_edge(clock);
            wait for 1 ns;
            expected_word := std_logic_vector(to_unsigned(16#30000000# + i, 32));
            assert read_data = expected_word
                report "FIFO read mismatch"
                severity failure;
        end loop;
        pop <= '0';
        assert empty = '1' and full = '0' and occupancy = 0
            report "Expected empty FIFO after drain"
            severity failure;

        report "PASS fifo_sync";
        done <= true;
        wait;
    end process;
end architecture sim;
