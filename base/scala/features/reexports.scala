object mathInternal:
  def clamp(value: Int, low: Int, high: Int): Int =
    math.max(low, math.min(high, value))

object prelude:
  export mathInternal.clamp

import prelude.clamp

@main def run(): Unit =
  println(clamp(15, 0, 10))
  println(clamp(-2, 0, 10))
