#lang racket

;; Assumes sibling modules `./json.rkt` and `./yaml.rkt` each provide `render`.
(define (format-value kind x)
  (define mod-path
    (if (equal? kind "json")
        '(file "./json.rkt")
        '(file "./yaml.rkt")))
  (define render (dynamic-require mod-path 'render))
  (render x))

(provide format-value)
