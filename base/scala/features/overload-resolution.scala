def describe(value: Int): String = s"int: $value"
def describe(value: String): String = s"text: $value"
def describe(first: Int, second: Int): String = s"pair: ${first + second}"

@main def run(): Unit =
  println(describe(42))
  println(describe("hi"))
  println(describe(3, 4))
