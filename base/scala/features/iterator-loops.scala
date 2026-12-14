def totalChars(words: Iterable[String]): Int =
  var total = 0
  for word <- words do
    total += word.length
  total

@main def run(): Unit =
  println(totalChars(List("ant", "bear", "cat")))
  println(totalChars(Nil))
