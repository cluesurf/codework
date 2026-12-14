-- Immutable records group typed named fields with dot-access selection.
let Book = { title : Text, pages : Natural }

let sicp
    : Book
    = { title = "SICP", pages = 657 }

let formatBook
    : Book -> Text
    = \(book : Book) -> "${book.title} (${Natural/show book.pages} pages)"

let _ = assert : formatBook sicp === "SICP (657 pages)"

in  { Book, sicp, summary = formatBook sicp }
