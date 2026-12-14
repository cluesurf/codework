def formatTag(prefix: String, text: String): String =
  prefix + text

val infoLog: String => String = formatTag("[info] ", _)

@main def run(): Unit =
  println(infoLog("ready"))
