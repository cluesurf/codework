let parse_or_default text fallback =
  try int_of_string text with
  | Failure _ -> fallback

let () =
  Printf.printf "%d\n" (parse_or_default "42" 0);
  Printf.printf "%d\n" (parse_or_default "bad" 0)
