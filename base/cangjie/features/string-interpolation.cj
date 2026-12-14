func formatStatus(name: String, unreadCount: Int64): String {
    return "Hello, ${name} (${unreadCount} unread)"
}

main() {
    println(formatStatus("Ada", 3))
}
