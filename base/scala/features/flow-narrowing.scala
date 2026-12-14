def measure(value: String | Int): Int = value match
  case text: String => text.length
  case number: Int => number

@main def run(): Unit =
  println(measure("ada"))
  println(measure(42))
