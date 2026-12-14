struct Book {
    title: &'static str,
    pages: u32,
}

fn summarize(book: &Book) -> String {
    format!("{} ({} pages)", book.title, book.pages)
}

fn main() {
    let sicp = Book { title: "SICP", pages: 657 };
    assert_eq!(summarize(&sicp), "SICP (657 pages)");
}
