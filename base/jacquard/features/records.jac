type Book = {
  title : Text,
  pages : Int
}

summarize : (Book) ->{} Text
summarize(book) = book.title ++ " (" ++ int.to-text(book.pages) ++ " pages)"

book = { title = "SICP", pages = 657 }
summary = summarize(book)
