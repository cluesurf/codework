(defun factorial (n)
  (loop for i from 1 to n
        for acc = 1 then (* acc i)
        finally (return acc)))

(list (expt 2 100)
      (factorial 30))
