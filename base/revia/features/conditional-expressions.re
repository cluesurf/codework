re 0.1 compact
unit @weather

fn @temperature_tier(%temp: int) -> text.utf8 {
  %tier = if %temp >= 30 { "hot" }
    else if %temp >= 15 { "mild" }
    else { "cold" }
  return %tier
}

fn @demo() -> text.utf8 {
  return @temperature_tier(22)
}
