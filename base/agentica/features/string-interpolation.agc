def format_status(name: String, unread_count: Int) -> String
  "Hello, #{name} (#{unread_count} unread)"
end

def main() -> Void
  puts(format_status("Ada", 3))
end
