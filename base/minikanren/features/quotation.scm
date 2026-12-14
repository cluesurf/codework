; Single-quote suppresses evaluation and preserves list structure
(define form '(+ 1 2))

(run* (q)
  (== q (list (length form) (car form) (eq? (car form) '+))))
; => ((3 + #t))
