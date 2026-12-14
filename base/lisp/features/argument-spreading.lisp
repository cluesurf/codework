(defun sum-three (first second third)
  (+ first second third))

(let ((numbers '(4 5 6)))
  (apply #'sum-three numbers))
