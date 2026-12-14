// Generate HTML API documentation with Scaladoc:
// scala-cli doc built-in-documentation-generator.scala -o docs/

/** Computes the tax-inclusive price.
  *
  * @param price base item price
  * @param rate fractional tax rate
  * @return total price including tax
  */
def addTax(price: Double, rate: Double): Double =
  price * (1.0 + rate)

@main def run(): Unit =
  println(addTax(100.0, 0.08))
