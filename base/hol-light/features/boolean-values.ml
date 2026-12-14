(* OCaml / HOL Light booleans are distinct from integers and strictly typed. *)
let is_ready = true;;
let has_error = false;;

let can_proceed = is_ready && not has_error;;
let failed = not is_ready || has_error;;
let comparison = false || (3 > 5);;

(* Writing `if 1 then true else false` fails statically: expected bool, got int. *)
let () =
  assert can_proceed;
  assert (not failed);
  assert (not comparison);
  Printf.printf "%b, %b, %b\n" can_proceed failed comparison;;
