pub fun second-value(pair : (a, b)) : b
  val (_, second) = pair
  second

pub fun main()
  println(second-value((10, 42)))
  println(second-value(("skip", "keep")))
