let
  formatStatus =
    name: unreadCount:
    "Hello, ${name} (${toString unreadCount} unread)";
in
assert formatStatus "Ada" 3 == "Hello, Ada (3 unread)";
{
  inherit formatStatus;
  sample = formatStatus "Ada" 3;
}
