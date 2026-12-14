(setq expr '(+ 2 3))
(setq op (car expr))                   ; +
(setq transformed (cons '* (cdr expr))) ; (* 2 3)
(setq result (eval transformed))

(princ (list op transformed result))   ; (+ (* 2 3) 6)
