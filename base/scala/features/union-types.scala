def formatId(id: Int | String): String = id match
  case number: Int => s"#$number"
  case handle: String => s"@$handle"

@main def run(): Unit =
  println(formatId(42))
  println(formatId("ada"))
