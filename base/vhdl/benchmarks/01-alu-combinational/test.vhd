library ieee;
use ieee.std_logic_1164.all;

entity testbench is
end entity testbench;

architecture sim of testbench is
    signal operation : std_logic_vector(2 downto 0) := (others => '0');
    signal operand_a : std_logic_vector(31 downto 0) := (others => '0');
    signal operand_b : std_logic_vector(31 downto 0) := (others => '0');
    signal result    : std_logic_vector(31 downto 0);
    signal zero_flag : std_logic;
begin
    dut : entity work.alu_combinational
        port map (
            operation => operation,
            operand_a => operand_a,
            operand_b => operand_b,
            result    => result,
            zero_flag => zero_flag
        );

    stimulus : process
        procedure check_vector (
            constant op            : std_logic_vector(2 downto 0);
            constant a             : std_logic_vector(31 downto 0);
            constant b             : std_logic_vector(31 downto 0);
            constant expected      : std_logic_vector(31 downto 0);
            constant expected_zero : std_logic
        ) is
        begin
            operation <= op;
            operand_a <= a;
            operand_b <= b;
            wait for 1 ns;
            assert result = expected and zero_flag = expected_zero
                report "ALU vector mismatch"
                severity failure;
        end procedure;
    begin
        check_vector("000", x"0000002A", x"00000010", x"0000003A", '0');
        check_vector("000", x"FFFFFFFF", x"00000001", x"00000000", '1');
        check_vector("001", x"00000100", x"00000100", x"00000000", '1');
        check_vector("001", x"00000010", x"00000004", x"0000000C", '0');
        check_vector("010", x"F0F0AA55", x"0FF00F0F", x"00F00A05", '0');
        check_vector("011", x"F000000F", x"00FF00F0", x"F0FF00FF", '0');
        check_vector("100", x"DEADBEEF", x"DEADBEEF", x"00000000", '1');
        check_vector("100", x"12345678", x"FFFFFFFF", x"EDCBA987", '0');
        report "PASS alu_combinational 8 vectors";
        wait;
    end process;
end architecture sim;
