import std/num/float64

pub alias point2d = (float64, float64)

pub fun manhattan(p : point2d) : float64
  val (x, y) = p
  abs(x) + abs(y)

pub fun main()
  val origin-offset : (float64, float64) = (3.0, 4.0)
  println(manhattan(origin-offset).show)
