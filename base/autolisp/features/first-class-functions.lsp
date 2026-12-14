(defun add-one (x) (+ x 1))
(defun square (x) (* x x))

(setq ops (list add-one square))
(setq value 3)
(foreach fn ops
  (setq value (apply fn (list value)))
)
(princ value) ; 16
