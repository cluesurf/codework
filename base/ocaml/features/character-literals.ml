let letter = 'A'
let omega = Uchar.of_int 0x03A9

let code_point_of_char c = Uchar.to_int (Uchar.of_char c)

let () =
  let letter_code = code_point_of_char letter in
  let omega_code = Uchar.to_int omega in
  assert (letter_code = 65);
  assert (omega_code = 937);
  Printf.printf "%d, %d\n" letter_code omega_code
