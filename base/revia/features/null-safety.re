re 0.1 compact
unit @cities

fn @find_city(%code: text.utf8) -> option<text.utf8> {
  if %code == "BKY" {
    return some("Berkeley")
  }
  return none
}

fn @city_or_unknown(%code: text.utf8) -> text.utf8 {
  return match @find_city(%code) {
    some(%name) => %name
    none => "unknown"
  }
}

fn @demo() -> (text.utf8, text.utf8) {
  return (@city_or_unknown("BKY"), @city_or_unknown("ZZZ"))
}
