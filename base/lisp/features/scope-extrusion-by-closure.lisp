(defun make-adder (offset)
  (lambda (value)
    (+ value offset)))

(let ((add-five (make-adder 5)))
  (funcall add-five 7))
