case class ServerOptions(
  host: String = "localhost",
  port: Int = 8080,
  tls: Boolean = false,
)

@main def run(): Unit =
  val options = ServerOptions(port = 9000)
  println(options)
