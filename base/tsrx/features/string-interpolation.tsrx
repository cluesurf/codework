export function formatStatus(name: string, unreadCount: number): string {
  return `Hello, ${name} (${unreadCount} unread)`
}

export function StatusBanner({ name, unreadCount }: { name: string; unreadCount: number }) @{
  const message = formatStatus(name, unreadCount)
  <>
    <p>{message}</p>
  </>
}

console.log(formatStatus('Ada', 3))
