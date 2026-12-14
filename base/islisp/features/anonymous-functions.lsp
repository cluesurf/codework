(defun make-adder (step)
  (lambda (x) (+ x step)))

(let ((add-five (make-adder 5)))
  (format (standard-output) "~D~%" (funcall add-five 7)))
