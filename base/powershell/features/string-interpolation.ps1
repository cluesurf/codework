function Format-Status {
    param([string]$Name, [int]$UnreadCount)

    return "Hello, $Name ($UnreadCount unread)"
}

Format-Status 'Ada' 3
