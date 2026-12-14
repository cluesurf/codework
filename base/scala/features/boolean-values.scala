@main def run(): Unit =
  val isReady: Boolean = true
  val hasError: Boolean = false
  println(isReady && !hasError)
  println(!isReady || hasError)
  println(false || (3 > 5))
  // Compile error: Found Int(1), Required Boolean
  // if 1 then println("invalid")
