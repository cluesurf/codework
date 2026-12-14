(* Raise a typed exception on non-positive input and recover in the caller. *)
exception Non_positive of int;;

let parse_positive text =
  let value = int_of_string text in
  if value <= 0 then raise (Non_positive value) else value;;

let safe_positive text =
  try parse_positive text
  with Non_positive _ | Failure _ -> 0;;

let () =
  assert (safe_positive "12" = 12);
  assert (safe_positive "-4" = 0);
  Printf.printf "%d, %d\n" (safe_positive "12") (safe_positive "-4");;
