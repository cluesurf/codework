let formatStatus = (name: string, unreadCount: int): string =>
  `Hello, ${name} (${Int.toString(unreadCount)} unread)`

let status = formatStatus("Ada", 3)
assert(status == "Hello, Ada (3 unread)")
Console.log(status)
