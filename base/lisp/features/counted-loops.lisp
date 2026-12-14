(defun sum-squares (limit)
  (loop for i from 1 to limit by 1
        sum (* i i)))

(sum-squares 5)
