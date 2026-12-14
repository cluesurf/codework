module Records exposing (Book, formatBook, sample)


type alias Book =
    { title : String
    , pages : Int
    }


formatBook : Book -> String
formatBook book =
    book.title ++ " (" ++ String.fromInt book.pages ++ " pages)"


sample : String
sample =
    formatBook { title = "SICP", pages = 657 }
