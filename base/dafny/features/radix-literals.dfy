// Dafny supports decimal and 0x hexadecimal literals natively;
// binary and octal strings can be decoded cleanly to matching integers.
function ParseRadix(digits: string, radix: int): int
  requires 2 <= radix <= 16
  decreases |digits|
{
  if |digits| == 0 then 0
  else ParseRadix(digits[..|digits| - 1], radix) * radix + (digits[|digits| - 1] as int - '0' as int)
}

method Main() {
  var hexValue := 0x2A;
  var binValue := ParseRadix("101010", 2);
  var octValue := ParseRadix("52", 8);
  assert hexValue == 42 && binValue == 42 && octValue == 42;
  print hexValue, ", ", binValue, ", ", octValue, "\n";
}
