export function formatStatus(name: string, unreadCount: number): string {
  return `Hello, ${name} (${unreadCount} unread)`;
}

export function StatusBanner({ name, unreadCount }: { name: string; unreadCount: number }) {
  return <p>{formatStatus(name, unreadCount)}</p>;
}

console.log(formatStatus("Ada", 3));
