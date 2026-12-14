@main def run(): Unit =
  val small: Byte = 127
  val port: Char = 65535.toChar
  val counter: Long = 1_000_000_000_000L
  println(s"Byte: bytes=${java.lang.Byte.BYTES} value=$small max=${Byte.MaxValue}")
  println(s"Char: bytes=${java.lang.Character.BYTES} value=${port.toInt} max=${Char.MaxValue.toInt}")
  println(s"Long: bytes=${java.lang.Long.BYTES} value=$counter")
