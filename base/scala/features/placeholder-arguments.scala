val incremented = List(1, 2, 3).map(_ + 1)
val difference: (Int, Int) => Int = _ - _

@main def run(): Unit =
  println(incremented)
  println(difference(10, 4))
