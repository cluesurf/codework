def httpLabel(code: Int): String = code match
  case 200 => "ok"
  case 404 => "not_found"
  case 500 => "server_error"
  case _ => "other"

@main def run(): Unit =
  for code <- List(200, 404, 418) do
    println(s"$code -> ${httpLabel(code)}")
