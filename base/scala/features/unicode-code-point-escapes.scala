val badge: String = "\u03BB \uD83D\uDE80"

@main def run(): Unit =
  val scalars = badge.codePoints().toArray.map(codePoint => f"0x$codePoint%04X").toList
  println(badge)
  println(scalars)
