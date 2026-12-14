#lang racket

(provide make-tree check-tree run-binary-trees)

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

(define (run-binary-trees max-depth)
  (define min-depth 4)
  (define effective-max (max (+ min-depth 2) max-depth))
  (define stretch-depth (+ effective-max 1))
  (define stretch-check (check-tree (make-tree stretch-depth)))
  (define long-lived-tree (make-tree effective-max))
  (define depths
    (let loop ([depth min-depth] [acc '()])
      (if (> depth effective-max)
          (reverse acc)
          (let* ([iterations (arithmetic-shift 1 (+ (- effective-max depth) min-depth))]
                 [total
                  (for/fold ([sum 0]) ([_ (in-range iterations)])
                    (+ sum (check-tree (make-tree depth))))])
            (loop (+ depth 2) (cons (list iterations depth total) acc))))))
  (values stretch-depth stretch-check depths effective-max (check-tree long-lived-tree)))
