(define base 10)

(define (add-base x)
  (+ x base))

(define (caller)
  (let ((base 100))
    ; Resolves base lexically to 10, not caller's local 100
    (add-base 5)))

(run* (q) (== q (caller)))
; => (15)
