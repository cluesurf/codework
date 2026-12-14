(* Anonymous fun expressions create lexical closures that capture step. *)
let make_adder step = fun x -> x + step;;

let add_five = make_adder 5;;

let () =
  assert (add_five 7 = 12);
  assert (make_adder 10 3 = 13);
  Printf.printf "%d, %d\n" (add_five 7) (make_adder 10 3);;
