(defun sum-to (n acc)
  (declare (optimize (speed 3) (debug 0)))
  (if (<= n 0)
      acc
      (sum-to (1- n) (+ acc n))))

(sum-to 100000 0)
