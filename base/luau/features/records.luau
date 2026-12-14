--!strict
type Book = {
  read title: string,
  read pages: number,
}

local function makeBook(title: string, pages: number): Book
  return table.freeze({
    title = title,
    pages = pages,
  })
end

local function formatBook(book: Book): string
  return `{book.title} ({book.pages} pages)`
end

local sicp = makeBook("SICP", 657)
assert(formatBook(sicp) == "SICP (657 pages)")
print(formatBook(sicp))
