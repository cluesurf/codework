structure Book where
  title : String
  pages : Nat

def formatBook (book : Book) : String :=
  s!"{book.title} ({book.pages} pages)"

def sicp : Book :=
  { title := "SICP", pages := 657 }

#eval formatBook sicp
