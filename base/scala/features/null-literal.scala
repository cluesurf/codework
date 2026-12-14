def displayName(nickname: String | Null): String =
  if nickname == null then "guest" else nickname

@main def run(): Unit =
  val nickname: String | Null = null
  println(displayName(nickname))
  println(displayName("Ada"))
