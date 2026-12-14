fun add-one(n : int) : int
  n + 1

fun square(n : int) : int
  n * n

pub fun apply-all(ops : list<(int) -> int>, start : int) : int
  ops.foldl(start, fn(acc, op) op(acc))

pub fun main()
  val pipeline : list<(int) -> int> = [add-one, square]
  println(apply-all(pipeline, 3))
