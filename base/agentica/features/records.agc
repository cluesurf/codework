struct Book
  title: String
  pages: Int
end

def format_book(book: Book) -> String
  "#{book.title} (#{book.pages} pages)"
end

def main() -> Void
  book = Book(title: "SICP", pages: 657)
  puts(format_book(book))
end
