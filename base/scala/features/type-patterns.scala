def describeAny(obj: Any): Int = obj match
  case n: Int => n * 2
  case s: String => s.length
  case _ => 0

@main def run(): Unit =
  println(describeAny(21))
  println(describeAny("hello"))
  println(describeAny(true))
