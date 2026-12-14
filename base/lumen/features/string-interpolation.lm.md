cell formatStatus(name: String, unreadCount: Int) -> String
  return "Hello, {name} ({unreadCount} unread)"
end

cell main() -> String
  return formatStatus("Ada", 3)
end
