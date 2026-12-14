@main def run(): Unit =
  val sum = BigDecimal("0.1") + BigDecimal("0.2")
  val expected = BigDecimal("0.3")
  val total = BigDecimal("19.99") * BigDecimal("3")
  println(sum == expected)
  println(total)
