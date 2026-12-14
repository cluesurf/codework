(* Binary, octal, and hexadecimal integer literals parse directly to int. *)
let from_bin = 0b101010;;
let from_oct = 0o52;;
let from_hex = 0x2A;;

let () =
  assert (from_bin = 42);
  assert (from_oct = 42);
  assert (from_hex = 42);
  assert (from_bin = from_oct && from_oct = from_hex);
  Printf.printf "%d\n" from_hex;;
