#[derive(Debug, Clone, PartialEq, rustus::ToData, rustus::FromData)]
pub struct Book {
    pub title: String,
    pub pages: u32,
}

fn format_book(book: &Book) -> String {
    format!("{} ({} pages)", book.title, book.pages)
}

fn main() {
    let book = Book { title: String::from("SICP"), pages: 657 };
    assert_eq!(format_book(&book), "SICP (657 pages)");
}
