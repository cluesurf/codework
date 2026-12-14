let Book = type { title!: Str, pages!: Int }

let formatBook = fun(book: Book) -> Str? do
  return(sprintf("%s (%d pages)", [book.title, book.pages]))
end

let sicp: Book = { title: "SICP", pages: 657 }
print(formatBook(sicp))
