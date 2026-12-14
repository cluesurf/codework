library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fifo_sync is
    generic (
        DATA_WIDTH : positive := 32;
        DEPTH_LOG2 : positive := 4
    );
    port (
        clock      : in  std_logic;
        reset      : in  std_logic;
        push       : in  std_logic;
        write_data : in  std_logic_vector(DATA_WIDTH - 1 downto 0);
        pop        : in  std_logic;
        read_data  : out std_logic_vector(DATA_WIDTH - 1 downto 0);
        full       : out std_logic;
        empty      : out std_logic;
        occupancy  : out unsigned(DEPTH_LOG2 downto 0)
    );
end entity fifo_sync;

architecture rtl of fifo_sync is
    constant DEPTH : positive := 2 ** DEPTH_LOG2;
    type memory_array_t is array (0 to DEPTH - 1) of std_logic_vector(DATA_WIDTH - 1 downto 0);

    signal storage       : memory_array_t := (others => (others => '0'));
    signal write_pointer : unsigned(DEPTH_LOG2 downto 0) := (others => '0');
    signal read_pointer  : unsigned(DEPTH_LOG2 downto 0) := (others => '0');
    signal full_int      : std_logic;
    signal empty_int     : std_logic;
begin
    empty_int <= '1' when write_pointer = read_pointer else '0';
    full_int  <= '1' when (write_pointer(DEPTH_LOG2) /= read_pointer(DEPTH_LOG2)) and
                          (write_pointer(DEPTH_LOG2 - 1 downto 0) = read_pointer(DEPTH_LOG2 - 1 downto 0))
                     else '0';

    empty     <= empty_int;
    full      <= full_int;
    occupancy <= write_pointer - read_pointer;

    process (clock)
    begin
        if rising_edge(clock) then
            if reset = '1' then
                write_pointer <= (others => '0');
                read_pointer  <= (others => '0');
                read_data     <= (others => '0');
            else
                if push = '1' and full_int = '0' then
                    storage(to_integer(write_pointer(DEPTH_LOG2 - 1 downto 0))) <= write_data;
                    write_pointer <= write_pointer + 1;
                end if;
                if pop = '1' and empty_int = '0' then
                    read_data <= storage(to_integer(read_pointer(DEPTH_LOG2 - 1 downto 0)));
                    read_pointer <= read_pointer + 1;
                end if;
            end if;
        end if;
    end process;
end architecture rtl;
