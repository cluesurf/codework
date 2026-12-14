struct Book {
    title: &'static str,
    pages: u32,
}

fn summarize(book: &Book) -> String {
    format!("{} ({} pages)", book.title, book.pages)
}

#[kani::proof]
fn verify_records() {
    let book = Book {
        title: "SICP",
        pages: 657,
    };
    assert_eq!(summarize(&book), "SICP (657 pages)");
}
