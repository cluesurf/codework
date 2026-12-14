struct Book {
  title : String
  pages : Int
}

fn summarize(book : Book) -> String {
  "\{book.title} (\{book.pages} pages)"
}

fn main {
  let book : Book = { title: "SICP", pages: 657 }
  println(summarize(book))
}
