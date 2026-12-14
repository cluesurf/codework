;; #. evaluates (factorial 6) at read/compile time and embeds 720 directly.
(eval-when (:compile-toplevel :load-toplevel :execute)
  (defun factorial (n)
    (if (<= n 1) 1 (* n (factorial (1- n))))))

(defconstant +fact-6+ #.(factorial 6))

(format t "~A~%" +fact-6+)
