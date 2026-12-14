(defun compute-scaled (a b c)
  (* (+ a b) c))

(format (standard-output) "~D~%" (compute-scaled 3 4 5))
