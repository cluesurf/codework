func formatStatus(name string, unreadCount int) string =>
  'Hello, ${name} (${unreadCount} unread)'

output status string = formatStatus('Ada', 3)
