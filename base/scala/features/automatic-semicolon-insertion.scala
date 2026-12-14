def formatTotal(price: Int, tax: Int): Int =
  val subtotal = price
  val addedTax = tax
  subtotal + addedTax

@main def run(): Unit =
  println(formatTotal(100, 8))
  println(formatTotal(25, 0))
