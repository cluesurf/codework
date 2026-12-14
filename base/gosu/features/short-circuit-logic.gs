var probeCount = 0

function safeDivides(divisor : int, dividend : int) : boolean {
  return divisor != 0 && (dividend % divisor == 0)
}

function probeSideEffect() : boolean {
  probeCount += 1
  return true
}

var divides = safeDivides(0, 10)
var skipped = true || probeSideEffect()
print("divides=${divides}, skipped=${skipped}, probeCount=${probeCount}")
