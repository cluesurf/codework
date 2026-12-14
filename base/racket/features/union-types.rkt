#lang typed/racket

(: format-id (-> (U Integer String) String))
(define (format-id id)
  (if (exact-integer? id)
      (format "#~a" id)
      (format "@~a" id)))

(displayln (format-id 42))
(displayln (format-id "ada"))
