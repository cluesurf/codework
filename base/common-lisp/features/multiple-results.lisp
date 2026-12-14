(defun divmod (dividend divisor)
  (values (truncate dividend divisor)
          (rem dividend divisor)))

(multiple-value-bind (quotient remainder) (divmod 17 5)
  (format t "quotient=~A remainder=~A~%" quotient remainder))
