#lang racket

(define scores
  (make-hash '(("ada" . 95)
               ("lin" . 88)
               ("sam" . 91))))

(hash-set! scores "lin" 92)

(displayln (hash-ref scores "lin"))
(displayln (hash-ref scores "ada"))
