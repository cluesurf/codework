#lang racket

(struct node (left right))

(define (make-tree depth)
  (if (= depth 0)
      (node #f #f)
      (node (make-tree (- depth 1))
            (make-tree (- depth 1)))))

(define (check-tree t)
  (if (not (node-left t))
      1
      (+ 1 (check-tree (node-left t)) (check-tree (node-right t)))))

(define args (current-command-line-arguments))
(define max-depth
  (if (> (vector-length args) 0)
      (let ([parsed (string->number (vector-ref args 0))])
        (if (and parsed (exact-integer? parsed)) parsed 14))
      14))

(define min-depth 4)
(define effective-max (max (+ min-depth 2) max-depth))
(define stretch-depth (+ effective-max 1))

(define stretch-check (check-tree (make-tree stretch-depth)))
(printf "stretch tree of depth ~a\t check: ~a\n" stretch-depth stretch-check)

(define long-lived-tree (make-tree effective-max))

(let loop ([depth min-depth])
  (when (<= depth effective-max)
    (define iterations (arithmetic-shift 1 (+ (- effective-max depth) min-depth)))
    (define total
      (for/fold ([acc 0]) ([_ (in-range iterations)])
        (+ acc (check-tree (make-tree depth)))))
    (printf "~a\t trees of depth ~a\t check: ~a\n" iterations depth total)
    (loop (+ depth 2))))

(printf "long lived tree of depth ~a\t check: ~a\n" effective-max (check-tree long-lived-tree))
