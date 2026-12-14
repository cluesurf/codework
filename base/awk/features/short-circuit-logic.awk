function safeDivides(divisor, dividend) {
  return divisor != 0 && (dividend % divisor == 0)
}

function probeSideEffect() {
  probeCount++
  return 1
}

BEGIN {
  probeCount = 0
  print safeDivides(0, 10) ? "true" : "false"
  print safeDivides(2, 10) ? "true" : "false"
  result = 1 || probeSideEffect()
  print (result ? "true" : "false"), probeCount
}
