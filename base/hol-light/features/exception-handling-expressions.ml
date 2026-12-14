(* A try/with expression yields an int directly without mutable temporaries. *)
let parse_or_default text fallback =
  try int_of_string text
  with Failure _ -> fallback;;

let () =
  assert (parse_or_default "42" 0 = 42);
  assert (parse_or_default "bad" 0 = 0);
  Printf.printf "%d, %d\n" (parse_or_default "42" 0) (parse_or_default "bad" 0);;
