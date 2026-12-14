def evenSumPairs(xs: List[Int], ys: List[Int]): List[(Int, Int)] =
  for
    x <- xs
    y <- ys
    if (x + y) % 2 == 0
  yield (x, y)

@main def run(): Unit =
  println(evenSumPairs(List(1, 2, 3), List(10, 20)))
