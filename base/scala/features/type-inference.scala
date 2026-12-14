@main def run(): Unit =
  val items = List(1, 2, 3)
  val doubled = items.map(_ * 2)
  val total = doubled.sum
  println(total)
