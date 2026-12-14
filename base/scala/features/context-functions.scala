case class TaxRate(rate: Double)

def totalWithTax(subtotal: Double): TaxRate ?=> Double =
  subtotal * (1.0 + summon[TaxRate].rate)

@main def run(): Unit =
  val standard =
    given TaxRate = TaxRate(0.1)
    totalWithTax(100.0)
  val luxury =
    given TaxRate = TaxRate(0.25)
    totalWithTax(80.0)
  println(s"$standard, $luxury")
