(defun sum-of-squares (/ i total)
  (setq i 1
        total 0)
  (repeat 5
    (setq total (+ total (* i i))
          i (1+ i))
  )
  total
)

(princ (sum-of-squares)) ; 55
