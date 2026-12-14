def findCity(code: String): Option[String] =
  if code == "BKY" then Some("Berkeley") else None

def cityOrUnknown(code: String): String =
  findCity(code).getOrElse("unknown")

@main def run(): Unit =
  println(cityOrUnknown("BKY"))
  println(cityOrUnknown("ZZZ"))
