class StringInterpolation {
  static Str formatStatus(Str name, Int unreadCount) {
    return "Hello, $name ($unreadCount unread)"
  }

  static Void main() {
    echo(formatStatus("Ada", 3))
  }
}
