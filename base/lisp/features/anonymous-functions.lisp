(defun make-adder (step)
  (lambda (value)
    (+ value step)))

(let ((add-five (make-adder 5)))
  (funcall add-five 7))
