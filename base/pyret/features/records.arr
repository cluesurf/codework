type Book = { title :: String, pages :: Number }

fun summarize(book :: Book) -> String:
  book.title + " (" + num-to-string(book.pages) + " pages)"
end

sicp = { title: "SICP", pages: 657 }

check:
  summarize(sicp) is "SICP (657 pages)"
end
