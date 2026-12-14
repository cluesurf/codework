fun formatStatus(name: String, unreadCount: Int): String =
    "Hello, $name ($unreadCount unread)"

fun main() {
    println(formatStatus("Ada", 3))
}
