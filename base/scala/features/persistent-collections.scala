def deriveVersion(base: Vector[Int], element: Int): (Vector[Int], Vector[Int]) =
  val next = base :+ element
  (base, next)

@main def run(): Unit =
  println(deriveVersion(Vector(1, 2, 3), 4))
