function formatStatus(name, unreadCount) {
  return `Hello, ${name} (${unreadCount} unread)`
}

console.log(formatStatus('Ada', 3))
console.log(formatStatus('Lin', 0))
