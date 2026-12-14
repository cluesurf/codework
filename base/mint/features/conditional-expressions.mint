module Weather {
  fun classifyTemp (temp : Number) : String {
    let tier =
      if (temp >= 30) {
        "hot"
      } else if (temp >= 15) {
        "mild"
      } else {
        "cold"
      }

    tier
  }
}
