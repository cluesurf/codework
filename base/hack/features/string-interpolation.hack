function formatStatus(string $name, int $unreadCount): string {
  return "Hello, {$name} ({$unreadCount} unread)";
}

<<__EntryPoint>>
function main(): void {
  echo formatStatus('Ada', 3) . "\n";
}
