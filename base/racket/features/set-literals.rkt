#lang racket

(define (unique-tag-count)
  (define tags (set "red" "blue" "red" "green"))
  (set-count tags))

(displayln (unique-tag-count))
