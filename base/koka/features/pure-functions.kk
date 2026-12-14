// `total` denotes Koka's empty effect row `<>`: zero I/O, zero exceptions, zero divergence.
pub fun square-sum(a : int, b : int) : total int
  a * a + b * b

// Attempting console I/O or global mutation inside a `total` function is rejected statically:
// fun invalid-pure(a : int) : total int
//   println(a)
//   a

pub fun main()
  println(square-sum(3, 4))
