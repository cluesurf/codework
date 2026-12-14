version 1.1

workflow format_status {
  input {
    String name = "Ada"
    Int unread_count = 3
  }
  output {
    String message = "Hello, ~{name} (~{unread_count} unread)"
  }
}
