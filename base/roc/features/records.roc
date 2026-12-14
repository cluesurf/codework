module [Book, format_book]

Book : { title : Str, pages : U64 }

format_book : Book -> Str
format_book = |book|
    "$(book.title) ($(Num.to_str(book.pages)) pages)"

sicp : Book
sicp = { title: "SICP", pages: 657 }

expect format_book(sicp) == "SICP (657 pages)"
