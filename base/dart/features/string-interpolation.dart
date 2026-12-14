String formatStatus(String name, int unreadCount) {
  return 'Hello, $name ($unreadCount unread)';
}

void main() {
  print(formatStatus('Ada', 3));
}
