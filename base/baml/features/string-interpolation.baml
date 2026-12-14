function formatStatus(name: string, unreadCount: int) -> string {
  `Hello, ${name} (${unreadCount} unread)`
}

function main() -> void {
  log.info(formatStatus("Ada", 3));
}
