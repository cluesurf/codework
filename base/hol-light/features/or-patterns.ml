(* Alternative patterns share one branch body using the | or-pattern combinator. *)
let is_weekend = function
  | "Sat" | "Sun" -> true
  | _ -> false;;

let () =
  assert (is_weekend "Sat");
  assert (is_weekend "Sun");
  assert (not (is_weekend "Mon"));
  Printf.printf "%b, %b, %b\n"
    (is_weekend "Sat") (is_weekend "Sun") (is_weekend "Mon");;
