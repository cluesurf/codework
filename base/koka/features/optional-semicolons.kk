pub fun sum-pair(a : int, b : int) : int
  val left = a + 1
  val right = b + 1
  left + right

pub fun main()
  println(sum-pair(3, 4))
  println(sum-pair(0, 0))
