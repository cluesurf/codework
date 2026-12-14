(* Option values require explicit pattern matching before accessing the payload. *)
let find_city = function
  | "BKY" -> Some "Berkeley"
  | _ -> None;;

let city_or_unknown code =
  match find_city code with
  | Some city -> city
  | None -> "unknown";;

let () =
  assert (city_or_unknown "BKY" = "Berkeley");
  assert (city_or_unknown "ZZZ" = "unknown");
  Printf.printf "%s, %s\n" (city_or_unknown "BKY") (city_or_unknown "ZZZ");;
