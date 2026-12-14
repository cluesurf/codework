module records {
  type Book = { title: str, pages: int }

  pure val sicp: Book = { title: "SICP", pages: 657 }

  pure def describeBook(book: Book): (str, int) =
    (book.title, book.pages)

  run recordsTest = {
    assert(describeBook(sicp) == ("SICP", 657))
  }
}
