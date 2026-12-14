#[derive(Drop)]
struct Book {
    title: ByteArray,
    pages: u32,
}

fn summarize_book(book: @Book) -> ByteArray {
    let title = book.title.clone();
    format!("{title} ({} pages)", *book.pages)
}

fn main() {
    let book = Book { title: "SICP", pages: 657 };
    assert_eq!(summarize_book(@book), "SICP (657 pages)");
}
