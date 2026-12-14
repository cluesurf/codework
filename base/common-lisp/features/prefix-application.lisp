;; Operators appear first in every parenthesized list with zero precedence ambiguity.
(defun compute-scaled (a b c)
  (* (+ a b) c))

(format t "~A~%" (compute-scaled 3 4 5))
(format t "~A~%" (compute-scaled 2 6 3))
