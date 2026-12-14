pub fun factorial(n : int) : div int
  if n <= 1 then 1
  else n * factorial(n - 1)

pub fun main()
  val power = pow(2, 100)
  val fact30 = factorial(30)
  println(power)
  println(fact30)
