formatStatus() {
  local name=$1
  local -i unreadCount=$2
  print -r -- "Hello, ${name} (${unreadCount} unread)"
}

formatStatus "Ada" 3
