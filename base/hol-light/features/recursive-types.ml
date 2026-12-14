(* Algebraic datatypes may reference themselves directly in constructor payloads. *)
type int_list =
  | Empty
  | Cons of int * int_list;;

let rec sum_list = function
  | Empty -> 0
  | Cons (head, tail) -> head + sum_list tail;;

let () =
  let sample = Cons (1, Cons (2, Cons (3, Empty))) in
  assert (sum_list sample = 6);
  assert (sum_list Empty = 0);
  Printf.printf "%d, %d\n" (sum_list sample) (sum_list Empty);;
