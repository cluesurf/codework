(defun factorial (n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(format (standard-output) "~D~%" (factorial 5))
