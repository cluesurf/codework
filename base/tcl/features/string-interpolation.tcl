proc formatStatus {name unreadCount} {
    return "Hello, $name ($unreadCount unread)"
}

puts [formatStatus "Ada" 3]
