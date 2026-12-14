def sumThree(first: Int, second: Int, third: Int): Int =
  first + second + third

def sumValues(values: Int*): Int =
  values.sum

@main def run(): Unit =
  val triple = (4, 5, 6)
  val numbers = List(10, -3, 2)
  println(Function.tupled(sumThree)(triple))
  println(sumValues(numbers*))
