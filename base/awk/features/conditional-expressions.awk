function classify(temperature,    tier) {
  tier = (temperature >= 30) ? "hot" : (temperature >= 15 ? "mild" : "cold")
  return tier
}

BEGIN {
  print classify(32)
  print classify(20)
  print classify(5)
}
