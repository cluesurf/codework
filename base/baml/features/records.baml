class Book {
  title: string
  pages: int
}

function formatBook(book: Book) -> string {
  `${book.title} (${book.pages} pages)`
}

function main() -> void {
  let book = Book { title: "SICP", pages: 657 };
  log.info(formatBook(book));
}
