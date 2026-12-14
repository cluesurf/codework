access(all) fun formatStatus(_ name: String, _ unreadCount: Int): String {
    return "Hello, \(name) (\(unreadCount) unread)"
}

access(all) fun main(): String {
    return formatStatus("Ada", 3)
}
