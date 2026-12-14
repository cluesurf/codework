let find_city = function
  | "BKY" -> Some "Berkeley"
  | _ -> None

let city_or_unknown code =
  Option.value (find_city code) ~default:"unknown"
