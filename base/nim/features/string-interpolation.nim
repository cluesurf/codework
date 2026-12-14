import std/strformat

proc formatStatus(name: string, unreadCount: int): string =
  fmt"Hello, {name} ({unreadCount} unread)"

echo formatStatus("Ada", 3)
