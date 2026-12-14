MAIN
  DEFINE book RECORD
    title CHAR(20),
    pages INTEGER
  END RECORD
  DEFINE summary CHAR(40)

  LET book.title = "SICP"
  LET book.pages = 657
  LET summary = book.title CLIPPED, " (", book.pages USING "<<<", " pages)"
  DISPLAY summary CLIPPED
END MAIN
