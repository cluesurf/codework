(defun compute-net-total (gross-amount discount-amount)
  (- gross-amount discount-amount)
)

(setq net-total (compute-net-total 250 45))
(princ net-total) ; 205
