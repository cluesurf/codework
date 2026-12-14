;; CLOS generic functions extend built-in classes after their definition.
(defgeneric even-number-p (value))

(defmethod even-number-p ((self integer))
  (zerop (mod self 2)))

(format t "4: ~A~%" (even-number-p 4))
(format t "7: ~A~%" (even-number-p 7))
