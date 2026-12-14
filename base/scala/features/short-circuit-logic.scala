var probeCount = 0

def probeSideEffect(): Boolean =
  probeCount += 1
  true

def safeDivides(divisor: Int, dividend: Int): Boolean =
  divisor != 0 && (dividend % divisor == 0)

@main def run(): Unit =
  println(safeDivides(0, 10))
  println(true || probeSideEffect())
  println(probeCount)
