def inspect(pair: (Int, Int)): (Int, (Int, Int)) = pair match
  case whole @ (x, y) => (x + y, whole)

@main def run(): Unit =
  println(inspect((3, 7)))
  println(inspect((0, 5)))
