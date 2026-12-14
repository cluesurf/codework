import chisel3._

def formatStatus(name: String, unreadCount: Int): String =
  s"Hello, $name ($unreadCount unread)"

val summary: String = formatStatus("Ada", 3)
