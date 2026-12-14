module library

struct Book {
    title: string,
    pages: int,
}

pub def describe(book: Book) -> string {
    return book.title + " (" + book.pages.to_string() + " pages)"
}

test "record exposes named immutable fields" {
    let book = Book { title: "SICP", pages: 657 }
    assert describe(book) == "SICP (657 pages)"
}
