extension (text: String)
  def words(): List[String] =
    text.trim.split("\\s+").toList

@main def run(): Unit =
  println("alpha beta gamma".words())
