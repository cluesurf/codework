;; Hyphens are ordinary identifier characters distinct from the - operator.
(defun compute-net-total (gross-amount discount-amount)
  (- gross-amount discount-amount))

(format t "~A~%" (compute-net-total 100 15))
(format t "~A~%" (compute-net-total 40 0))
