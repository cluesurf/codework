import Base

type Book:
  case MkBook:
    title: String
    pages: U64

def summary(book: Book) -> String:
  match book:
    case MkBook{title, pages}:
      title ++ " (" ++ U64.to_string(pages) ++ " pages)"

def main() -> String:
  summary(MkBook{"SICP", 657})
