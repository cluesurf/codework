let binary = 0b101010 in
let octal = 0o52 in
let hex = 0x2A in
{
  binary = binary,
  octal = octal,
  hex = hex,
  all_equal = binary == 42 && octal == 42 && hex == 42,
}
