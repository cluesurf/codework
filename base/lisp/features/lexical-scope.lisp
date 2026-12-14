(let ((base 10))
  (defun add-base (x)
    (+ x base)))

(defun call-with-local-base ()
  (let ((base 100))
    (add-base 5)))

(call-with-local-base)
