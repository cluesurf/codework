let divides a b = b mod a = 0

(* Bind an infix operator alias to call [divides] between its operands. *)
let ( /? ) = divides

let () =
  assert (3 /? 12);
  assert (not (5 /? 12));
  Printf.printf "%b, %b\n" (3 /? 12) (5 /? 12)
