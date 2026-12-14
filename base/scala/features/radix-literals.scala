@main def run(): Unit =
  val hexValue = 0x2A
  val binaryValue = Integer.parseInt("101010", 2)
  val octalValue = Integer.parseInt("52", 8)
  println(hexValue)
  println(hexValue == binaryValue && binaryValue == octalValue)
