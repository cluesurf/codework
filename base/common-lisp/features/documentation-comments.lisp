(defun double (n)
  "Return twice the numeric argument N.

Parameters:
  N - an integer or real number to scale.
Returns:
  The product (* 2 N)."
  (* 2 n))

(format t "~A~%" (double 6))
(format t "~A~%" (documentation 'double 'function))
