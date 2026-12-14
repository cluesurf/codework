// Immutable value struct with named field access
struct Book:
    title: string
    pages: int

let book = Book { "SICP", 657 }
let summary = book.title + " (" + string(book.pages) + " pages)"
assert summary == "SICP (657 pages)"
print(summary)
