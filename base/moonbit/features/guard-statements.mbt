fn parse_username(raw : String) -> String? {
  guard raw.length() > 0 else { return None }
  Some("@\{raw}")
}

fn main {
  println("\{parse_username("ada")} \{parse_username("")}")
}
