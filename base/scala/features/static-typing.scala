def lineTotal(unitPrice: Int, quantity: Int): Int =
  unitPrice * quantity

@main def run(): Unit =
  val total: Int = lineTotal(15, 3)
  println(total)
