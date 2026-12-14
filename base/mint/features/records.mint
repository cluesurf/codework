type Book {
  title : String,
  pages : Number
}

module Library {
  fun summary : String {
    let book = { title: "SICP", pages: 657 }
    "#{book.title} (#{book.pages} pages)"
  }
}
