pub fun sum-even-range(start : int, finish : int, step : int) : int
  val count = (finish - start) / step
  list(0, count).map(fn(k) start + k * step).sum

pub fun main()
  println(sum-even-range(2, 10, 2))
