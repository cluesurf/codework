def concatNames(first: String, last: String): String =
  first + " " + last

@main def run(): Unit =
  val fullName = concatNames("Ada", "Lovelace")
  val version = "v" + "2"
  println(fullName)
  println(version)
