pub fun make-adder(step : int) : ((int) -> int)
  fn(x) x + step

pub fun main()
  val add-five = make-adder(5)
  val add-ten = make-adder(10)
  println(add-five(7))
  println(add-ten(3))
