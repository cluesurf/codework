import chisel3._

def positiveRatio(numerator: Int, denominator: Int): Int = {
  assert(denominator > 0, "denominator must be positive")
  numerator / denominator
}

val quotient: Int = positiveRatio(12, 3)
