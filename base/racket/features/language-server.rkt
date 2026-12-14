#lang typed/racket

;; Install and launch the Racket LSP server:
;;   raco pkg install racket-langserver
;;   racket -l racket-langserver

(provide greet)

(: greet (-> String String))
(define (greet name)
  (format "Hello, ~a!" name))

(displayln (greet "Ada"))
