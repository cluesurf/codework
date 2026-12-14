// Interpolated strings embed Power Fx expressions directly inside braced slots
formatStatus(name: Text, unreadCount: Number): Text =
    $"Hello, {name} ({unreadCount} unread)";

statusMessage = formatStatus("Ada", 3); // "Hello, Ada (3 unread)"
zeroUnread = formatStatus("Grace", 0);  // "Hello, Grace (0 unread)"
