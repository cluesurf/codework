(defparameter *current-tax* 5)

(defun apply-tax (price)
  (+ price *current-tax*))

(format t "outside: ~A~%" (apply-tax 100))
(let ((*current-tax* 12))
  (format t "inside:  ~A~%" (apply-tax 100)))
(format t "after:   ~A~%" (apply-tax 100))
