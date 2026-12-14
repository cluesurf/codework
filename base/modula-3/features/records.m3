MODULE Records;

IMPORT Fmt;

TYPE
  Book = RECORD
    title: TEXT;
    pages: INTEGER;
  END;

PROCEDURE FormatBook (READONLY book: Book): TEXT =
BEGIN
  RETURN book.title & " (" & Fmt.Int (book.pages) & " pages)";
END FormatBook;

CONST
  Classic = Book {title := "SICP", pages := 657};
BEGIN
  EVAL FormatBook (Classic);
END Records.
