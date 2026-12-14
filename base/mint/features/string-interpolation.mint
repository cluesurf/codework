module Messages {
  fun formatStatus (name : String, unreadCount : Number) : String {
    "Hello, #{name} (#{unreadCount} unread)"
  }

  fun demo : String {
    formatStatus("Ada", 3)
  }
}
