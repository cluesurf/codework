(defconstant +max-retries+ 3)

(defun total-attempts (extra)
  (+ +max-retries+ extra))

(format t "~A~%" (total-attempts 2))
