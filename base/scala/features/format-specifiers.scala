def formatRow(label: String, value: Double): String =
  f"$label%-6s=$value%.2f"

@main def run(): Unit =
  println(formatRow("pi", 3.14159))
  println(formatRow("e", 2.71828))
