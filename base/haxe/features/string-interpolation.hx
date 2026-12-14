class Main {
    static function formatStatus(name:String, unreadCount:Int):String {
        return 'Hello, $name ($unreadCount unread)';
    }

    static function main() {
        trace(formatStatus("Ada", 3));
    }
}
