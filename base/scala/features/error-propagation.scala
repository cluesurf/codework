def parsePort(raw: String): Either[String, Int] =
  raw.toIntOption.toRight("invalid port")

def checkPrivileged(port: Int): Either[String, Int] =
  if port < 1024 then Left("privileged port") else Right(port)

def openPort(raw: String): Either[String, Int] =
  for
    port <- parsePort(raw)
    valid <- checkPrivileged(port)
  yield valid

@main def run(): Unit =
  println(openPort("8080"))
  println(openPort("80"))
