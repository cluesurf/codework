import std.conv : text;
import std.stdio : writeln;

string formatStatus(string name, int unreadCount) {
    return text(i"Hello, $(name) ($(unreadCount) unread)");
}

void main() {
    writeln(formatStatus("Ada", 3));
}
