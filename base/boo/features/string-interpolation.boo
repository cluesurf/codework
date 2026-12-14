def formatStatus(name as string, unreadCount as int) as string:
    return "Hello, $(name) ($(unreadCount) unread)"

summary = formatStatus("Ada", 3)
print(summary)                   # Hello, Ada (3 unread)
print(formatStatus("Grace", 0))  # Hello, Grace (0 unread)
