;; Definitions, conditionals, and calls all share uniform S-expression syntax.
(defun factorial (n)
  (if (<= n 1)
      1
      (* n (factorial (- n 1)))))

(format t "~A~%" (factorial 5))
(format t "~A~%" (factorial 0))
