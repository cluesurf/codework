;; &REST collects any number of trailing arguments into a list.
(defun sum-all (&rest values)
  (reduce #'+ values :initial-value 0))

(format t "~A~%" (sum-all 1 2 3 4))
(format t "~A~%" (sum-all))
