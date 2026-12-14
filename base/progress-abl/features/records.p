/* Named record buffers store typed fields accessible by field name */
DEFINE TEMP-TABLE ttBook NO-UNDO
    FIELD title AS CHARACTER
    FIELD pages AS INTEGER.

FUNCTION formatBook RETURNS CHARACTER (INPUT bookTitle AS CHARACTER, INPUT bookPages AS INTEGER):
    RETURN bookTitle + " (" + STRING(bookPages) + " pages)".
END FUNCTION.

CREATE ttBook.
ASSIGN
    ttBook.title = "SICP"
    ttBook.pages = 657.

PUT UNFORMATTED formatBook(ttBook.title, ttBook.pages) SKIP. /* SICP (657 pages) */
