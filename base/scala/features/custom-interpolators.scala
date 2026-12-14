extension (sc: StringContext)
  def csv(args: Any*): String =
    val escaped = args.map { value =>
      val text = value.toString
      if text.contains(",") then s"\"$text\"" else text
    }
    sc.parts.zipAll(escaped, "", "").map((part, arg) => part + arg).mkString

@main def run(): Unit =
  val city = "Portland, OR"
  val zip = 97201
  println(csv"$city,$zip")
  val plainCity = "Bend"
  val plainZip = 97701
  println(csv"$plainCity,$plainZip")
