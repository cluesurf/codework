pub fun make-adder(offset : int) : ((int) -> int)
  val captured = offset
  fn(value) value + captured

pub fun main()
  val add-seven = make-adder(7)
  val add-ten = make-adder(10)
  println(add-seven(5))
  println(add-ten(5))
