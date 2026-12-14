export function formatStatus(name, unreadCount) {
  return `Hello, ${name} (${unreadCount} unread)`
}

export function InboxBanner({ name, unreadCount }) {
  return <p>{formatStatus(name, unreadCount)}</p>
}
