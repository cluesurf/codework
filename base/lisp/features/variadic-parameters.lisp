(defun sum-all (&rest values)
  (reduce #'+ values :initial-value 0))

(sum-all 1 2 3 4)
