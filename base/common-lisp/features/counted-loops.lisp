(defun sum-squares (start end)
  (loop for i from start to end by 1
        sum (* i i)))

(format t "~A~%" (sum-squares 1 5))
(format t "~A~%" (sum-squares 1 3))
