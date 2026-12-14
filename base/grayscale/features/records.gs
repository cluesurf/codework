struct Book {
  title: str,
  pages: i32,
}

fn summarize(book: Book) -> str {
  return format("{} ({} pages)", book.title, book.pages);
}

fn main() -> i32 {
  let sicp: Book = Book { title: "SICP", pages: 657 };
  print(summarize(sicp));
  return 0;
}
