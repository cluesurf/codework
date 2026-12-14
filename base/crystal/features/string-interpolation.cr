def format_status(name : String, unread_count : Int32) : String
  "Hello, #{name} (#{unread_count} unread)"
end

puts format_status("Ada", 3)
