fn parse_or_default(text : String, fallback : Int) -> Int {
  try {
    @strconv.parse_int(text)
  } catch {
    _ => fallback
  }
}

fn main {
  println("\{parse_or_default("42", 0)} \{parse_or_default("bad", 0)}")
}
