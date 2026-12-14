formatStatus := method(name, unreadCount,
    "Hello, #{name} (#{unreadCount} unread)" interpolate
)

status := formatStatus("Ada", 3)
status println // Hello, Ada (3 unread)
