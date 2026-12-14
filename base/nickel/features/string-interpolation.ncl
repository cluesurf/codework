let format_status = fun name unread_count =>
  "Hello, %{name} (%{std.to_string unread_count} unread)"
in
{
  status = format_status "Ada" 3,
}
