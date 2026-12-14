let formatStatus = fun(name: Str, unreadCount: Int) -> Str? do
  return(sprintf("Hello, %s (%d unread)", [name, unreadCount]))
end

print(formatStatus("Ada", 3))
