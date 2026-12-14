;; Returning a lambda extends the lifetime of the captured OFFSET binding.
(defun make-adder (offset)
  (lambda (value)
    (+ value offset)))

(let ((add-seven (make-adder 7))
      (add-ten (make-adder 10)))
  (format t "~A~%" (funcall add-seven 5))
  (format t "~A~%" (funcall add-ten 5)))
