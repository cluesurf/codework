import scala.collection.mutable

def lookupUpdatedScore(name: String): Int =
  val scores = mutable.Map("ada" -> 95, "lin" -> 88, "sam" -> 91)
  scores("lin") = 92
  scores(name)

@main def run(): Unit =
  println(lookupUpdatedScore("lin"))
  println(lookupUpdatedScore("ada"))
