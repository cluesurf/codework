  PROGRAM
  MAP
FormatBook PROCEDURE(BookType rec),STRING
  END
BookType GROUP,TYPE
title      STRING(40)
pages      LONG
         END
book     LIKE(BookType)

  CODE
  book.title = 'SICP'
  book.pages = 657
  MESSAGE(FormatBook(book))

FormatBook PROCEDURE(BookType rec)
  CODE
  RETURN CLIP(rec.title) & ' (' & rec.pages & ' pages)'
