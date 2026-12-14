class StringInterpolation {
    def static String formatStatus(String name, int unreadCount) '''Hello, «name» («unreadCount» unread)'''

    def static void main(String[] args) {
        println(formatStatus("Ada", 3)) // Hello, Ada (3 unread)
    }
}
