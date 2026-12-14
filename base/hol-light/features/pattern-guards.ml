(* when clauses attach boolean guard predicates to structural pattern arms. *)
let compare_pair = function
  | (x, y) when x = y -> "equal"
  | (x, y) when x > y -> "greater"
  | _ -> "less";;

let () =
  assert (compare_pair (3, 3) = "equal");
  assert (compare_pair (5, 2) = "greater");
  assert (compare_pair (1, 4) = "less");
  Printf.printf "%s, %s, %s\n"
    (compare_pair (3, 3)) (compare_pair (5, 2)) (compare_pair (1, 4));;
