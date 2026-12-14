pub fn radix_values() -> #(Int, Int, Int, Bool) {
  let binary = 0b101010
  let octal = 0o52
  let hexadecimal = 0x2A
  let all_equal = binary == 42 && octal == 42 && hexadecimal == 42
  #(binary, octal, hexadecimal, all_equal)
}
