;; Lexical LET around DEFUN captures base = 10 regardless of caller bindings.
(let ((base 10))
  (defun add-base (x)
    (+ x base)))

(defun call-with-local-base ()
  (let ((base 100))
    (declare (ignore base))
    (add-base 5)))

(format t "~A~%" (call-with-local-base))
