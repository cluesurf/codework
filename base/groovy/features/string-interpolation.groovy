String formatStatus(String name, int unreadCount) {
    return "Hello, ${name} (${unreadCount} unread)"
}

assert formatStatus('Ada', 3) == 'Hello, Ada (3 unread)'
println formatStatus('Ada', 3)
