(* The wildcard _ discards ignored components without unused-variable warnings. *)
let second_value (_, second) = second;;

let () =
  assert (second_value (10, 42) = 42);
  assert (second_value ("skip", "keep") = "keep");
  Printf.printf "%d, %s\n" (second_value (10, 42)) (second_value ("skip", "keep"));;
