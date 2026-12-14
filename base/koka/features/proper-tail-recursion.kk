pub fun sum-to(n : int, acc : int = 0) : div int
  if n <= 0 then acc
  else sum-to(n - 1, acc + n)

pub fun main()
  println(sum-to(100_000, 0))
