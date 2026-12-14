@main def run(): Unit =
  val base = 10
  val next = base + 5
  var count = 0
  count += 1
  count += 1
  println(s"$base $next $count")
