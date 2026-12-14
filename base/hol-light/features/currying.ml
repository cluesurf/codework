(* Multi-parameter functions curry automatically into nested unary functions. *)
let multiply a b = a * b;;
let double = multiply 2;;

let () =
  assert (double 9 = 18);
  assert (multiply 2 9 = 18);
  Printf.printf "%d\n" (double 9);;
