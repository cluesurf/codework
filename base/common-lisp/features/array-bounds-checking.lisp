(defun read-at (nums index)
  (aref nums index))

(let ((nums #(10 20 30)))
  (format t "index 2: ~A~%" (read-at nums 2))
  (handler-case (read-at nums 5)
    (error (err)
      (format t "index 5: bounds error (~A)~%" (type-of err)))))
