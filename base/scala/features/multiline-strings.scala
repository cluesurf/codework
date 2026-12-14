val address = """Line 1
Line 2"""

@main def run(): Unit =
  val lines = address.linesIterator.toList
  println(lines.length)
  println(address)
