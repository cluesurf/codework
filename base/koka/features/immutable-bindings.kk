pub fun main()
  val port = 8080
  val next-port = port + 1
  // Reassigning an immutable val binding fails at compile time:
  // port := 9090
  println(next-port)
