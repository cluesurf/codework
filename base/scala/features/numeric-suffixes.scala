@main def run(): Unit =
  val small: Byte = 127
  val wide = 1000L
  val ratio = 0.5f
  val precise = 0.5d
  println(s"Byte=${java.lang.Byte.BYTES} value=$small")
  println(s"Long=${java.lang.Long.BYTES} value=$wide")
  println(s"Float=${java.lang.Float.BYTES} value=$ratio")
  println(s"Double=${java.lang.Double.BYTES} value=$precise")
