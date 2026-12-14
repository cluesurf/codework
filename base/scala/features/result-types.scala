def parsePort(text: String): Either[String, Int] =
  text.toIntOption match
    case None => Left("invalid port")
    case Some(port) if port >= 1 && port <= 65535 => Right(port)
    case Some(_) => Left("out of range")

@main def run(): Unit =
  for raw <- List("8080", "0", "abc") do
    println(s"$raw -> ${parsePort(raw)}")
