def sumAll(values: Int*): Int =
  values.sum

@main def run(): Unit =
  println(sumAll(1, 2, 3, 4))
  println(sumAll())
