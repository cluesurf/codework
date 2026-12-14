newtype Int8 = x: int | -128 <= x <= 127
newtype UInt16 = x: int | 0 <= x <= 65535
newtype Int64 = x: int | -9223372036854775808 <= x <= 9223372036854775807

method Main() {
  var small: Int8 := 127;
  var port: UInt16 := 65535;
  var counter: Int64 := 1_000_000_000_000;
  // Compiles to 1-byte signed, 2-byte unsigned, and 8-byte signed machine integers.
  assert small == 127 && port == 65535 && counter == 1_000_000_000_000;
  print small, " (1B), ", port, " (2B), ", counter, " (8B)\n";
}
