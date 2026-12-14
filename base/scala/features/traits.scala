trait Summarizable:
  def summary(): String

case class Article(title: String) extends Summarizable:
  def summary(): String = s"Article: $title"

def printSummary[T <: Summarizable](item: T): String = item.summary()

@main def run(): Unit =
  println(printSummary(Article("Notes")))
