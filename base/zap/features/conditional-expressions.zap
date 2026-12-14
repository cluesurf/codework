pub struct Weather {
  pub fn tier_for(temp :: i64) -> String {
    tier = if temp >= 30 {
      "hot"
    } else if temp >= 15 {
      "mild"
    } else {
      "cold"
    }
    tier
  }
}
