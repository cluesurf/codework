export function formatStatus(name: string, unreadCount: number): string {
  return `Hello, ${name} (${unreadCount} unread)`;
}

console.log(formatStatus("Ada", 3));
