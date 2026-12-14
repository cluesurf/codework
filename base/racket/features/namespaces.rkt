#lang racket

(module csv racket/base
  (require racket/string)
  (provide format)
  (define (format items) (string-join items ",")))

(module tsv racket/base
  (require racket/string)
  (provide format)
  (define (format items) (string-join items "\t")))

(require (prefix-in csv: (submod "." csv))
         (prefix-in tsv: (submod "." tsv)))

(displayln (csv:format '("a" "b")))
(displayln (tsv:format '("a" "b")))
