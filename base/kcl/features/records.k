schema Book:
    title: str
    pages: int

book = Book {
    title = "SICP"
    pages = 657
}

summary = "${book.title} (${book.pages} pages)"
assert summary == "SICP (657 pages)"
