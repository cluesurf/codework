pub fun apply-twice(f : (int) -> int, value : int) : int
  f(f(value))

pub fun main()
  println(apply-twice(fn(x) x + 3, 4))
  println(apply-twice(fn(x) x * 2, 3))
