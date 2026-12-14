library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu_combinational is
    port (
        operation : in  std_logic_vector(2 downto 0);
        operand_a : in  std_logic_vector(31 downto 0);
        operand_b : in  std_logic_vector(31 downto 0);
        result    : out std_logic_vector(31 downto 0);
        zero_flag : out std_logic
    );
end entity alu_combinational;

architecture rtl of alu_combinational is
    signal computed : std_logic_vector(31 downto 0);
begin
    process (all)
    begin
        case operation is
            when "000" =>
                computed <= std_logic_vector(unsigned(operand_a) + unsigned(operand_b));
            when "001" =>
                computed <= std_logic_vector(unsigned(operand_a) - unsigned(operand_b));
            when "010" =>
                computed <= operand_a and operand_b;
            when "011" =>
                computed <= operand_a or operand_b;
            when "100" =>
                computed <= operand_a xor operand_b;
            when others =>
                computed <= (others => '0');
        end case;
    end process;

    result    <= computed;
    zero_flag <= '1' when computed = x"00000000" else '0';
end architecture rtl;
