class Report:
  var computeCount = 0
  lazy val summary: String =
    computeCount += 1
    "total=42"

@main def run(): Unit =
  val report = new Report
  val first = report.summary
  val second = report.summary
  println(s"$first, $second, count=${report.computeCount}")
