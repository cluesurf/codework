(* apply_twice accepts a unary function and invokes it twice on the input. *)
let apply_twice fn value = fn (fn value);;

let () =
  assert (apply_twice (fun x -> x + 3) 4 = 10);
  assert (apply_twice (fun x -> x * 2) 3 = 12);
  Printf.printf "%d, %d\n"
    (apply_twice (fun x -> x + 3) 4)
    (apply_twice (fun x -> x * 2) 3);;
