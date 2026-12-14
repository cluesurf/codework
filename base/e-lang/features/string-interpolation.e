def formatStatus(name :String, unreadCount :int) :String {
    return `Hello, $name ($unreadCount unread)`
}

println(formatStatus("Ada", 3))
