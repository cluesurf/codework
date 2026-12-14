export function formatStatus(name: string, unreadCount: i32): string {
  return `Hello, ${name} (${unreadCount} unread)`;
}

const status: string = formatStatus("Ada", 3);
assert(status == "Hello, Ada (3 unread)");
