use std::fmt;

struct Book {
    title: str,
    pages: int,
}

fn format_book() -> str {
    let book = Book { title: "SICP", pages: 657 };
    return book.title + " (" + fmt::int_to_str(book.pages) + " pages)";
}
