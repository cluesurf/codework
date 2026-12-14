module conditional_expressions {
  pure def classify(temp: int): str = {
    val tier =
      if (temp >= 30) "hot"
      else if (temp >= 15) "mild"
      else "cold"
    tier
  }

  run conditionalTest = {
    assert(classify(32) == "hot" and classify(20) == "mild" and classify(5) == "cold")
  }
}
