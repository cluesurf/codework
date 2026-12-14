def format-status [name: string, unread_count: int]: nothing -> string {
  $"Hello, ($name) \(($unread_count) unread\)"
}

print (format-status "Ada" 3)
