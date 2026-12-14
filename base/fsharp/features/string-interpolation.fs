let formatStatus name unreadCount =
    $"Hello, {name} ({unreadCount} unread)"

printfn "%s" (formatStatus "Ada" 3)
