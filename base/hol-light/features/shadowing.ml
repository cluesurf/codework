(* Each let binding shadows the previous meaning of value without mutation. *)
let transformed =
  let value = "42" in
  let value = int_of_string value in
  let value = value * 2 in
  value;;

let () =
  assert (transformed = 84);
  Printf.printf "%d\n" transformed;;
