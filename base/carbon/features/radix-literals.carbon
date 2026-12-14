library "radix_literals";

// Carbon supports binary (0b) and hexadecimal (0x) integer literals
// and intentionally omits octal (0o) literals.
fn VerifyRadices() -> (i32, i32, i32, bool) {
  let from_binary: i32 = 0b101010;
  let from_hex: i32 = 0x2A;
  let from_decimal: i32 = 42;
  let equal: bool = (from_binary == from_hex) and (from_hex == from_decimal);
  return (from_binary, from_hex, from_decimal, equal);
}
