(defun compute-scaled (a b c)
  (* (+ a b) c)
)

(setq result (compute-scaled 3 4 5))
(princ result) ; 35
