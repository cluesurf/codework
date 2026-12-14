import ballerina/io;

function formatStatus(string name, int unreadCount) returns string {
    return string `Hello, ${name} (${unreadCount} unread)`;
}

public function main() {
    io:println(formatStatus("Ada", 3));
}
