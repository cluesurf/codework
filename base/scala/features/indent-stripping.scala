@main def run(): Unit =
  val poem =
    """|first
       |  second""".stripMargin
  println(poem.linesIterator.toList)
  println(poem.startsWith("first"))
