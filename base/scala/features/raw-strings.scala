def windowsPath(): String =
  """C:\users\ada\notes.txt"""

@main def run(): Unit =
  val rawPath = windowsPath()
  println(rawPath)
  println(rawPath.count(_ == '\\'))
