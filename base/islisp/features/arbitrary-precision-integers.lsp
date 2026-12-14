(defun factorial (n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(format (standard-output) "2^100 = ~D~%" (expt 2 100))
(format (standard-output) "30!   = ~D~%" (factorial 30))
