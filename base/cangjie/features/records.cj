struct Book {
    public Book(public let title: String, public let pages: Int64) {}

    public func summary(): String {
        return "${this.title} (${this.pages} pages)"
    }
}

main() {
    let book = Book("SICP", 657)
    println(book.summary())
}
