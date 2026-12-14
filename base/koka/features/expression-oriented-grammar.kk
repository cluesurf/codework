pub fun parity(n : int) : string
  val label = if n % 2 == 0 then "even" else "odd"
  label

pub fun main()
  println(parity(4))
  println(parity(7))
