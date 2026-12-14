(* Parenthesized operators apply in prefix position before their operands. *)
let compute_scaled a b c =
  ( * ) (( + ) a b) c;;

let () =
  assert (compute_scaled 3 4 5 = 35);
  assert (compute_scaled 2 6 3 = 24);
  Printf.printf "%d, %d\n" (compute_scaled 3 4 5) (compute_scaled 2 6 3);;
