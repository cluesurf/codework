module demo.Records

struct Book = { title, pages }

function formatBook = |book| -> book: title() + " (" + book: pages() + " pages)"

function main = |args| {
  let book = Book("SICP", 657): frozenCopy()
  println(formatBook(book))
}
