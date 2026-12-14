(define-macro (label-expr x)
  (string x " = " (eval x)))

(println (label-expr (+ 2 3)))
