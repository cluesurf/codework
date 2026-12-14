public struct Book(title: String, pages: Long) {
    public def this(title: String, pages: Long) {
        property(title, pages);
    }

    public def summary(): String {
        return title + " (" + pages + " pages)";
    }

    public static def main(args: Rail[String]) {
        val book = Book("SICP", 657);
        Console.OUT.println(book.summary());
    }
}
