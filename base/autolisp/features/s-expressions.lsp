(defun factorial (n)
  (if (<= n 1)
    1
    (* n (factorial (- n 1)))
  )
)

(setq result (factorial 5))
(princ result) ; 120
