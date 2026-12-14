(defun block-scope-demo ()
  (let ((total 10)
        (inner-total nil))
    (let ((total 25))
      (setf inner-total total))
    (list inner-total total)))

(format t "~A~%" (block-scope-demo))
