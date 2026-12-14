;; APPLY spreads the trailing list as individual positional arguments.
(defun sum-three (first second third)
  (+ first second third))

(let ((numbers '(4 5 6)))
  (format t "~A~%" (apply #'sum-three numbers))
  (format t "~A~%" (apply #'sum-three '(10 -3 2))))
