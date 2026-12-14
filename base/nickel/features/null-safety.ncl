let MaybeString = [| 'Some String, 'None |] in
let find_city : String -> MaybeString = match {
  "BKY" => 'Some "Berkeley",
  _ => 'None,
}
in
let city_or_unknown : String -> String = fun code =>
  find_city code
  |> match {
    'Some city => city,
    'None => "unknown",
  }
in
{
  found = city_or_unknown "BKY",
  missing = city_or_unknown "ZZZ",
}
