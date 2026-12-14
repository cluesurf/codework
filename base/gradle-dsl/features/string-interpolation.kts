fun formatStatus(name: String, unreadCount: Int): String =
    "Hello, $name ($unreadCount unread)"

println(formatStatus("Ada", 3))
