// Idiomatic Jsonnet workaround for string interpolation uses `%` named mapping
// placeholders (equivalent to std.format).
local formatStatus(name, unreadCount) =
  'Hello, %(name)s (%(unreadCount)d unread)' % {
    name: name,
    unreadCount: unreadCount,
  };

{
  formatStatus:: formatStatus,
  status: formatStatus('Ada', 3),   // "Hello, Ada (3 unread)"
}
