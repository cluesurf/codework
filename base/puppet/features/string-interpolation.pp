function format_status(String $name, Integer $unread_count) >> String {
  "Hello, ${name} (${unread_count} unread)"
}

$banner = format_status('Ada', 3)
