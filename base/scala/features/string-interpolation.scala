def formatStatus(name: String, unreadCount: Int): String =
  s"Hello, $name ($unreadCount unread)"

@main def run(): Unit =
  println(formatStatus("Ada", 3))
