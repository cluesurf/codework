def middle[A, B, C](triple: (A, B, C)): B = triple match
  case (_, y, _) => y

@main def run(): Unit =
  println(middle((1, 42, 9)))
  println(middle(("a", "b", "c")))
