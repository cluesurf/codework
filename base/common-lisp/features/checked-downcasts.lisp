(declaim (ftype (function (t) fixnum) string-length-or-minus-one))

(defun string-length-or-minus-one (value)
  (typecase value
    (string (length (the string value)))
    (otherwise -1)))

(format t "~A~%" (string-length-or-minus-one "hello"))
(format t "~A~%" (string-length-or-minus-one 42))
