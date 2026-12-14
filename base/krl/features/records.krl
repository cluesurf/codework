[Book UNIT Basic
  <title (a String)>
  <pages (a Integer)>]

[SICPBook UNIT Individual
  <SELF (a Book with
    title = "SICP"
    pages = 657)>]

(DEFINEQ
  (formatBook (book)
    (CONCAT (GETVALUE book 'title) " (" (GETVALUE book 'pages) " pages)")))

(formatBook 'SICPBook) ; => "SICP (657 pages)"
