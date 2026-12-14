library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package bitstring_construction_demo is
    function pack_header(version, flags, length : natural) return std_logic_vector;
    constant sample_header : std_logic_vector(15 downto 0);
    constant first_byte    : natural;
    constant second_byte   : natural;
    constant header_bits   : natural;
end package bitstring_construction_demo;

package body bitstring_construction_demo is
    function pack_header(version, flags, length : natural) return std_logic_vector is
    begin
        return std_logic_vector(
            to_unsigned(version, 4) &
            to_unsigned(flags, 4) &
            to_unsigned(length, 8)
        );
    end function pack_header;

    constant sample_header : std_logic_vector(15 downto 0) := pack_header(6, 3, 42);
    constant first_byte    : natural := to_integer(unsigned(sample_header(15 downto 8)));
    constant second_byte   : natural := to_integer(unsigned(sample_header(7 downto 0)));
    constant header_bits   : natural := sample_header'length;
end package body bitstring_construction_demo;
