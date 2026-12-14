def comparePair(pair: (Int, Int)): String = pair match
  case (x, y) if x == y => "equal"
  case (x, y) if x > y => "greater"
  case _ => "less"

@main def run(): Unit =
  println(comparePair((3, 3)))
  println(comparePair((5, 2)))
  println(comparePair((1, 4)))
