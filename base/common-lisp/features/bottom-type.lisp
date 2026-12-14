;; NIL is the empty bottom type in Common Lisp and is a subtype of every type.
(declaim (ftype (function (string) nil) fail)
         (ftype (function (integer) integer) require-positive))

(defun fail (message)
  (error "~A" message))

(defun require-positive (n)
  (if (> n 0)
      n
      (fail "value must be positive")))

(format t "nil subtype of integer: ~A~%" (subtypep 'nil 'integer))
(format t "~A~%" (require-positive 8))
(handler-case (require-positive -1)
  (error (err) (format t "diverged: ~A~%" err)))
