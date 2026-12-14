object stats:
  def min(a: Int, b: Int): Int = if a <= b then a else b
  def max(a: Int, b: Int): Int = if a >= b then a else b
  def abs(x: Int): Int = if x < 0 then -x else x

import stats.{min, max}

@main def run(): Unit =
  println(min(3, 7))
  println(max(3, 7))
  // Compile error: Not found: abs
  // println(abs(-3))
