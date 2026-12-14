; newLISP macros (fexprs) receive unevaluated expressions and re-evaluate on demand
(set 'ticks 0)
(define (next-tick)
  (inc ticks))

(define-macro (repeat-twice value-expr)
  (+ (eval value-expr) (eval value-expr)))

(println (repeat-twice (next-tick)))
