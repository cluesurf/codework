def summarize(): Int =
  val count = 42
  val scores = List(1.5, 2.5)
  count + scores.length

@main def run(): Unit =
  println(summarize())
