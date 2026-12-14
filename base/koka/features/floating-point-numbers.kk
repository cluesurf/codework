import std/num/float64

pub fun circle-area(radius : float64) : float64
  3.141592653589793 * radius * radius

pub fun main()
  val area = circle-area(2.5)
  val pos-inf = 1.0 / 0.0
  val not-a-number = 0.0 / 0.0
  println(area.show)
  println("inf=" ++ pos-inf.is-posinf.show)
  println("nan=" ++ not-a-number.is-nan.show ++ ", neq=" ++ (not-a-number != not-a-number).show)
