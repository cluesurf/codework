def isWeekend(day: String): Boolean = day match
  case "Sat" | "Sun" => true
  case _ => false

@main def run(): Unit =
  for day <- List("Sat", "Sun", "Mon") do
    println(s"$day -> ${isWeekend(day)}")
