pub fn is_weekend(day: String) -> Bool {
  case day {
    "Sat" | "Sun" -> True
    _ -> False
  }
}

pub fn demo() -> #(Bool, Bool, Bool) {
  #(is_weekend("Sat"), is_weekend("Sun"), is_weekend("Mon"))
}
