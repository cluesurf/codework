struct Book {
    let title: String
    let pages: Int

    var summary: String {
        "\(title) (\(pages) pages)"
    }
}

let book = Book(title: "SICP", pages: 657)
print(book.summary)
