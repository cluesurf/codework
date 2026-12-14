WITH { title: "SICP", pages: 657 } AS book
WITH book,
     book.title + " (" + toString(book.pages) + " pages)" AS summary
RETURN book.title, book.pages, summary;
