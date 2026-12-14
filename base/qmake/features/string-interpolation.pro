defineReplace(formatStatus) {
    name = $$1
    unreadCount = $$2
    return("Hello, $${name} ($${unreadCount} unread)")
}

status = $$formatStatus("Ada", 3)
message($$status)
