(defun apply-twice (fn value)
  (apply fn (list (apply fn (list value))))
)

(setq result (apply-twice '(lambda (x) (+ x 3)) 4))
(princ result) ; 10
