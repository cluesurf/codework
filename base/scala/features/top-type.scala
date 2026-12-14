def describeAny(value: Any): String = value match
  case n: Int => n.toString
  case s: String => s
  case b: Boolean => b.toString
  case other => other.toString

@main def run(): Unit =
  println(describeAny(42))
  println(describeAny("ok"))
  println(describeAny(true))
