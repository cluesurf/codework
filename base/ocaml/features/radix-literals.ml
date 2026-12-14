let from_binary = 0b101010
let from_octal = 0o52
let from_hex = 0x2A

let () =
  assert (from_binary = 42);
  assert (from_octal = 42);
  assert (from_hex = 42);
  assert (from_binary = from_octal && from_octal = from_hex);
  Printf.printf "%d\n" from_binary
