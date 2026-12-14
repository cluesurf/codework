(defun format-price (amount &key (currency "USD") (round-digits 2))
  (format nil "~A ~,vF" currency round-digits amount))

(format t "~S~%" (format-price 19.95 :currency "EUR"))
(let ((positional-args '(19.95 "EUR")))
  (handler-case
      (apply #'format-price positional-args)
    (program-error (err)
      (format t "rejected: ~A~%" (type-of err)))))
