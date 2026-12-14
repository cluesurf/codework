use vstd::prelude::*;

verus! {

pub struct Book {
    pub title: &'static str,
    pub pages: u32,
}

pub fn page_count(book: &Book) -> (pages: u32)
    ensures
        pages == book.pages,
{
    book.pages
}

} // verus!

pub fn format_book(book: &Book) -> String {
    format!("{} ({} pages)", book.title, page_count(book))
}

fn main() {
    let book = Book { title: "SICP", pages: 657 };
    assert_eq!(format_book(&book), "SICP (657 pages)");
}
