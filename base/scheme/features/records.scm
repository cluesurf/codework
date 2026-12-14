(import (scheme base)
        (scheme write))

(define-record-type <book>
  (make-book title pages)
  book?
  (title book-title)
  (pages book-pages))

(define (book-summary book)
  (string-append (book-title book)
                 " ("
                 (number->string (book-pages book))
                 " pages)"))

(define sicp (make-book "SICP" 657))

(display (book-summary sicp))
(newline)
