FormatStatus(Name : string, UnreadCount : int) : string =
    "Hello, {Name} ({UnreadCount} unread)"

RunFormatStatus() : string =
    FormatStatus("Ada", 3)
