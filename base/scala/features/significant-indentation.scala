def classifySign(n: Int): String =
  if n > 0 then
    "positive"
  else if n < 0 then
    "negative"
  else
    "zero"

@main def run(): Unit =
  println(classifySign(5))
  println(classifySign(0))
  println(classifySign(-2))
