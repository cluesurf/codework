String formatStatus(String name, Integer unreadCount)
        => "Hello, ``name`` (``unreadCount`` unread)";

shared void run() {
    print(formatStatus("Ada", 3));
}
