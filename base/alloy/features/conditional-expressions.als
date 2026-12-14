fun temperatureTier[temp: Int]: String {
  let tier = (temp >= 30 implies "hot" else (temp >= 15 implies "mild" else "cold")) |
    tier
}

pred checkTiers {
  temperatureTier[32] = "hot"
  temperatureTier[20] = "mild"
  temperatureTier[5] = "cold"
}

run checkTiers for 7 Int
