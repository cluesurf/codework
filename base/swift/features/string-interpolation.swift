func formatStatus(name: String, unreadCount: Int) -> String {
    "Hello, \(name) (\(unreadCount) unread)"
}

print(formatStatus(name: "Ada", unreadCount: 3))
