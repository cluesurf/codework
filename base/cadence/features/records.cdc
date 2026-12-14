access(all) struct Book {
    access(all) let title: String
    access(all) let pages: Int

    init(title: String, pages: Int) {
        self.title = title
        self.pages = pages
    }

    access(all) view fun summary(): String {
        return "\(self.title) (\(self.pages) pages)"
    }
}

access(all) fun main(): String {
    let sicp = Book(title: "SICP", pages: 657)
    return sicp.summary()
}
