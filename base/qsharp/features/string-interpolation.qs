namespace Example {
    function FormatStatus(name : String, unreadCount : Int) : String {
        return $"Hello, {name} ({unreadCount} unread)";
    }

    @EntryPoint()
    function Main() : String {
        return FormatStatus("Ada", 3);
    }
}
