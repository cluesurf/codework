(defun first-even (nums)
  (dolist (n nums -1)
    (when (evenp n)
      (return-from first-even n))))

(format t "~A~%" (first-even '(1 3 8 10)))
(format t "~A~%" (first-even '(1 3 5)))
