#lang racket

(struct book (title pages) #:transparent)

(define (book-summary entry)
  (format "~a (~a pages)" (book-title entry) (book-pages entry)))

(define sicp (book "SICP" 657))
(displayln (book-summary sicp))
