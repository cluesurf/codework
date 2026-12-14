type int_list =
  | Empty
  | Cons of int * int_list

let rec sum_list = function
  | Empty -> 0
  | Cons (head, tail) -> head + sum_list tail

let () =
  Printf.printf "%d\n" (sum_list (Cons (1, Cons (2, Cons (3, Empty)))));
  Printf.printf "%d\n" (sum_list Empty)
