def formatStatus(name: String, unreadCount: Int32): String =
    "Hello, ${name} (${unreadCount} unread)"

def main(): Unit \ IO =
    println(formatStatus("Ada", 3))
