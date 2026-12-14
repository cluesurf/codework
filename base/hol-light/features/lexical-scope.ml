(* add_base closes over its defining lexical environment where base = 10. *)
let base = 10;;
let add_base x = x + base;;

let call_with_local_base () =
  let base = 100 in
  ignore base;
  add_base 5;;

let () =
  assert (call_with_local_base () = 15);
  Printf.printf "%d\n" (call_with_local_base ());;
