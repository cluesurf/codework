def pioneerRecord(): (String, Int) =
  ("Ada", 1843)

@main def run(): Unit =
  val record = pioneerRecord()
  val (name, year) = record
  println(s"${record._1}, ${record._2}")
  println(s"$name, $year")
