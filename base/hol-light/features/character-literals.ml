(* Single-byte char literals hold ASCII characters; Uchar.t holds Unicode scalars. *)
let letter : char = 'A';;
let omega : Uchar.t = Uchar.of_int 0x03A9;;

let letter_code = Char.code letter;;
let omega_code = Uchar.to_int omega;;

let () =
  assert (letter_code = 65);
  assert (omega_code = 937);
  Printf.printf "%d, %d\n" letter_code omega_code;;
