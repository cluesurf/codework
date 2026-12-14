module Records

record Book where
  constructor MkBook
  title : String
  pages : Nat

formatBook : Book -> String
formatBook book = book.title ++ " (" ++ show book.pages ++ " pages)"

summary : String
summary = formatBook (MkBook "SICP" 657)
