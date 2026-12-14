(defun compute-net-total (gross-amount discount-amount)
  (- gross-amount discount-amount))

(format (standard-output) "~D~%" (compute-net-total 100 15))
