class ShortCircuitLogic {
  Int probeCount := 0

  static Bool safeDivides(Int divisor, Int dividend) {
    return divisor != 0 && (dividend % divisor == 0)
  }

  Bool probeSideEffect() {
    probeCount += 1
    return true
  }

  Void main() {
    divides := safeDivides(0, 10)
    shorted := true || probeSideEffect()
    echo("divides=$divides shorted=$shorted probeCount=$probeCount")
  }
}
