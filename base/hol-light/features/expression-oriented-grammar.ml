(* Every conditional evaluates directly to a value without mutable temporaries. *)
let parity n =
  let label = if n mod 2 = 0 then "even" else "odd" in
  label;;

let () =
  assert (parity 4 = "even");
  assert (parity 7 = "odd");
  Printf.printf "%s, %s\n" (parity 4) (parity 7);;
