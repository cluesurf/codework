fn formatStatus(name, unreadCount) {
    `Hello, ${name} (${unreadCount} unread)`
}

let status = formatStatus("Ada", 3);
print(status); // Hello, Ada (3 unread)
