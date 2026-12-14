def classify(temperature: Int): String =
  val tier =
    if temperature >= 30 then "hot"
    else if temperature >= 15 then "mild"
    else "cold"
  tier

@main def run(): Unit =
  println(classify(32))
  println(classify(20))
  println(classify(5))
