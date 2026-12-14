structure Book where
  title : String
  pages : Nat

def formatBook (book : Book) : String :=
  s!"{book.title} ({book.pages} pages)"

def summary : String :=
  formatBook { title := "SICP", pages := 657 }
