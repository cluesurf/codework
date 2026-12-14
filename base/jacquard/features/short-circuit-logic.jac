effect Probe where {
  tick : () -> Unit
}

safeDivides : (Int, Int) ->{} Bool
safeDivides(divisor, dividend) =
  divisor != 0 && (dividend % divisor == 0)

probeSideEffect() = {
  tick()
  true
}

check-short-circuit() = (safeDivides(0, 10), true || probeSideEffect())
