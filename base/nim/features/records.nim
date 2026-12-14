type
  Book = object
    title: string
    pages: int

proc summary(book: Book): string =
  book.title & " (" & $book.pages & " pages)"

let book = Book(title: "SICP", pages: 657)
echo summary(book)
