def parseOrDefault(text: String, fallback: Int): Int =
  try text.toInt
  catch case _: NumberFormatException => fallback

@main def run(): Unit =
  println(parseOrDefault("42", 0))
  println(parseOrDefault("bad", 0))
