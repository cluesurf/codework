type book = {
  title: string,
  pages: int,
}

let summarizeBook = (book: book): string =>
  `${book.title} (${Int.toString(book.pages)} pages)`

let sicp = {title: "SICP", pages: 657}
let summary = summarizeBook(sicp)

assert(summary == "SICP (657 pages)")
Console.log(summary)
