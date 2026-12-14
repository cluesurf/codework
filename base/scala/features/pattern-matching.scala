def classifyScore(score: Int): String = score match
  case 100 => "perfect"
  case n if n >= 80 && n <= 99 => "strong"
  case n if n >= 60 && n <= 79 => "passing"
  case _ => "retry"

@main def run(): Unit =
  for score <- List(100, 88, 65, 42) do
    println(s"$score -> ${classifyScore(score)}")
