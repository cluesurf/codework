struct Book {
    title: String,
    pages: u32,
}

fn summarize(book: &Book) -> String {
    format!("{} ({} pages)", book.title, book.pages)
}

fn main() {
    let book = Book {
        title: String::from("SICP"),
        pages: 657,
    };
    let summary = summarize(&book);
    assert_eq!(summary, "SICP (657 pages)");
    println!("{summary}");
}
