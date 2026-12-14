classify_temp temp =
  let tier = if (>= temp 30) { "hot" } else { if (>= temp 15) { "mild" } else { "cold" } }
  tier

main = ((classify_temp 32), (classify_temp 20), (classify_temp 8))
