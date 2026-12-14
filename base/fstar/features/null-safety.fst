module NullSafety

let find_city (code : string) : option string =
  if code = "BKY" then Some "Berkeley" else None

let city_or_unknown (code : string) : string =
  match find_city code with
  | Some city -> city
  | None -> "unknown"

let verify_null_safety () : Lemma
  (city_or_unknown "BKY" == "Berkeley" /\
   city_or_unknown "ZZZ" == "unknown") = ()
