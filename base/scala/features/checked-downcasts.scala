def stringLengthOrMinusOne(value: Any): Int = value match
  case text: String => text.length
  case _ => -1

@main def run(): Unit =
  println(stringLengthOrMinusOne("hello"))
  println(stringLengthOrMinusOne(42))
