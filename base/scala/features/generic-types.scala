def firstOrDefault[T](items: List[T], fallback: T): T =
  items.headOption.getOrElse(fallback)

@main def run(): Unit =
  val firstNumber = firstOrDefault(List(10, 20), 0)
  val firstLabel = firstOrDefault(Nil, "none")
  println(s"$firstNumber $firstLabel")
