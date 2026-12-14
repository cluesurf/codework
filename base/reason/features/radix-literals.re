let binary = 0b101010;
let octal = 0o52;
let hexadecimal = 0x2A;

let () = {
  assert(binary == 42);
  assert(octal == 42);
  assert(hexadecimal == 42);
  assert(binary == octal && octal == hexadecimal);
  Printf.printf("%d, %d, %d\n", binary, octal, hexadecimal);
};
