fn is_weekend(day : String) -> Bool {
  match day {
    "Sat" | "Sun" => true
    _ => false
  }
}

fn main {
  println("\{is_weekend("Sat")} \{is_weekend("Sun")} \{is_weekend("Mon")}")
}
