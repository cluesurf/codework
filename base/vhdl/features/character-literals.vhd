package character_literals_demo is
    -- VHDL character is a distinct 8-bit ISO 8859-1 character type.
    constant letter      : character := 'A';
    constant letter_code : natural   := character'pos(letter);
    constant latin_e     : character := 'e';
    constant latin_code  : natural   := character'pos(latin_e);
    -- Unicode scalars beyond 255 (Greek capital omega U+03A9 = 937) use numeric code points.
    subtype unicode_scalar is natural range 0 to 16#10FFFF#;
    constant omega_code  : unicode_scalar := 16#03A9#;
end package character_literals_demo;
