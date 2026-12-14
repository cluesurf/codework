record Book
  title: String
  pages: Int
end

cell main() -> String
  let book = Book(title: "SICP", pages: 657)
  return "{book.title} ({book.pages} pages)"
end
