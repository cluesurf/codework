struct Book {
  title: string;
  pages: u64;
}

contract Library {
  fn summarize(book: Book) -> string {
    return book.title + " (" + to_string(book.pages) + " pages)";
  }

  entry verify_book() {
    let book: Book = Book { title: "SICP", pages: 657 };
    guard summarize(book) == "SICP (657 pages)";
  }
}
