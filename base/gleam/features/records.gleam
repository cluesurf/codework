import gleam/int

pub type Book {
  Book(title: String, pages: Int)
}

pub fn summarize(book: Book) -> String {
  book.title <> " (" <> int.to_string(book.pages) <> " pages)"
}

pub fn demo() -> String {
  summarize(Book(title: "SICP", pages: 657))
}
