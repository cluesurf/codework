formatStatus = lambda name: str, unreadCount: int -> str {
    "Hello, ${name} (${unreadCount} unread)"
}

assert formatStatus("Ada", 3) == "Hello, Ada (3 unread)"
