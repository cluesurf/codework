component ShortCircuitDemo {
  state probeCount : Number = 0

  fun safeDivides (divisor : Number, dividend : Number) : Bool {
    divisor != 0 && (dividend % divisor == 0)
  }

  fun probeSideEffect : Bool {
    next { probeCount: probeCount + 1 }
    true
  }

  fun check : Tuple(Bool, Bool, Number) {
    let divResult = safeDivides(0, 10)
    let orResult = true || probeSideEffect()
    {divResult, orResult, probeCount}
  }

  fun render : Html {
    <span>"#{probeCount}"</span>
  }
}
