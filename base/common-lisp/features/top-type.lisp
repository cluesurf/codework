;; T is the universal supertype containing every Common Lisp object.
(declaim (ftype (function (t) string) describe-any))

(defun describe-any (value)
  (declare (type t value))
  (typecase value
    (integer (format nil "~D" value))
    (string value)
    (boolean (if value "true" "false"))
    (t (princ-to-string value))))

(format t "~S~%" (describe-any 42))
(format t "~S~%" (describe-any "ok"))
(format t "~S~%" (describe-any t))
