def format-book [book: record<title: string, pages: int>]: nothing -> string {
  $"($book.title) \(($book.pages) pages\)"
}

let book: record<title: string, pages: int> = {
  title: "SICP"
  pages: 657
}

print (format-book $book)
