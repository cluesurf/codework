(defun make-adder (step)
  (lambda (value)
    (+ value step)))

(let ((add-five (make-adder 5)))
  (format t "~A~%" (funcall add-five 7))
  (format t "~A~%" (funcall (make-adder 10) 3)))
