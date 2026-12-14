object csv:
  def format(fields: List[String]): String = fields.mkString(",")

object tsv:
  def format(fields: List[String]): String = fields.mkString("\t")

@main def run(): Unit =
  val row = List("a", "b")
  println(csv.format(row))
  println(tsv.format(row))
