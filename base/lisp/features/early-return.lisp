(defun first-even (nums)
  (dolist (n nums -1)
    (when (evenp n)
      (return-from first-even n))))

(list (first-even '(1 3 4 6)) (first-even '(1 3 5)))
