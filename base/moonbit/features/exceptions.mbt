suberror NonPositiveError {
  NotPositive(Int)
}

fn parse_positive(text : String) -> Int raise {
  let value = @strconv.parse_int(text)
  if value <= 0 {
    raise NotPositive(value)
  }
  value
}

fn safe_positive(text : String) -> Int {
  try {
    parse_positive(text)
  } catch {
    _ => 0
  }
}

fn main {
  println("\{safe_positive("12")} \{safe_positive("-4")}")
}
