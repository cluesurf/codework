(* Explicit parameter and return annotations are checked statically before running. *)
let line_total (unit_price : int) (quantity : int) : int =
  unit_price * quantity;;

(* Calling line_total "15" 3 is rejected at compile time. *)
let () =
  assert (line_total 15 3 = 45);
  Printf.printf "%d\n" (line_total 15 3);;
