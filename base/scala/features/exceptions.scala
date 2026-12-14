def parsePositive(text: String): Int =
  val value = text.toInt
  if value <= 0 then throw IllegalArgumentException("must be positive")
  value

def safePositive(text: String): Int =
  try parsePositive(text)
  catch case _: Exception => 0

@main def run(): Unit =
  println(safePositive("12"))
  println(safePositive("-4"))
