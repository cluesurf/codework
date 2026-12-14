pub fun pair-identity() : (int, string)
  val id = fn(x) x
  (id(42), id("ok"))

pub fun main()
  val (n, text) = pair-identity()
  println(n.show ++ ", " ++ text)
