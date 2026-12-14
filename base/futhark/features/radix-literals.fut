-- Futhark supports binary (0b) and hexadecimal (0x) integer prefixes;
-- octal literals are not in the lexer, so base-8 52 is written explicitly.
def from_binary : i64 = 0b101010
def from_hex : i64 = 0x2A
def from_octal : i64 = 5 * 8 + 2

entry main : (bool, i64) =
  let all_equal = from_binary == 42 && from_hex == 42 && from_octal == 42
  in (all_equal, from_hex)
