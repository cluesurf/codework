MODULE RecordsDemo;
  IMPORT Strings;

  TYPE
    Book* = RECORD
      title-: ARRAY 32 OF CHAR;
      pages-: INTEGER
    END;

  PROCEDURE Summary* (OUT result: ARRAY OF CHAR);
    VAR b: Book; num: ARRAY 16 OF CHAR;
  BEGIN
    b.title := "SICP"; b.pages := 657;
    Strings.IntToString(b.pages, num);
    result := b.title + " (" + num + " pages)"
  END Summary;

END RecordsDemo.
