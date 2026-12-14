class Book : Object {
    public string title { get; construct; }
    public int pages { get; construct; }

    public Book (string title, int pages) {
        Object (title: title, pages: pages);
    }

    public string summary () {
        return @"$title ($pages pages)";
    }
}

void main () {
    var book = new Book ("SICP", 657);
    print ("%s\n", book.summary ());
}
