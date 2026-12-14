var formatStatus = Fn.new { |name, unreadCount|
  return "Hello, %(name) (%(unreadCount) unread)"
}

System.print(formatStatus.call("Ada", 3))
