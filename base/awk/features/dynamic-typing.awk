function dynamicSequence(results,    slot) {
  slot = 10
  results[1] = slot + 5
  slot = "ten"
  results[2] = length(slot)
}

BEGIN {
  dynamicSequence(results)
  print results[1], results[2]
}
