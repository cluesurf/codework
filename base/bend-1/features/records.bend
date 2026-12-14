object Book { title, pages }

def describe(book):
  open Book: book
  return (book.title, book.pages)

def main:
  sicp = Book { title: "SICP", pages: 657 }
  return describe(sicp)
