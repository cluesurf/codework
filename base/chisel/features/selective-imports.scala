package stats {
  object Ops {
    def min(a: Int, b: Int): Int = if (a < b) a else b
    def max(a: Int, b: Int): Int = if (a > b) a else b
    def abs(a: Int): Int = if (a < 0) -a else a
  }
}

import stats.Ops.{min, max}

val low: Int = min(3, 7)
val high: Int = max(3, 7)
// abs(-3) is an unbound-name compile error here
