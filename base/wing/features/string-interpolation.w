let formatStatus = (name: str, unreadCount: num): str => {
  return "Hello, {name} ({unreadCount} unread)";
};

let status = formatStatus("Ada", 3);
assert(status == "Hello, Ada (3 unread)");
