@main def run(): Unit =
  val port = 8080
  val nextPort = port + 1
  println(nextPort)
  // Compile error: Reassignment to val port
  // port = 9090
