LOCAL book, summary
book = CREATEOBJECT("Book", "SICP", 657)
summary = book.title + " (" + TRANSFORM(book.pages) + " pages)"
? summary  && "SICP (657 pages)"

DEFINE CLASS Book AS Custom
  title = ""
  pages = 0
  PROCEDURE Init(cTitle, nPages)
    THIS.title = cTitle
    THIS.pages = nPages
  ENDPROC
ENDDEFINE
