fn format_status(name : String, unread_count : Int) -> String {
  "Hello, \{name} (\{unread_count} unread)"
}

fn main {
  println(format_status("Ada", 3))
}
