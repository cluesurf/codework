; Transpile to C via ECL (`ecl -c -s hello.lisp`) or to JS via Parenscript:
(defun greet (name)
  (declare (type string name))
  (concatenate 'string "Hello, " name "!"))

(format t "~a~%" (greet "Ada"))
