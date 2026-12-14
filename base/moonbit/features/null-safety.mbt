fn find_city(code : String) -> String? {
  if code == "BKY" {
    Some("Berkeley")
  } else {
    None
  }
}

fn city_or_unknown(code : String) -> String {
  find_city(code).unwrap_or("unknown")
}

fn main {
  println("\{city_or_unknown("BKY")} \{city_or_unknown("ZZZ")}")
}
