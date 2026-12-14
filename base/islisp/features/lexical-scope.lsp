(defglobal base 10)

(defun add-base (x)
  (+ x base))

(defun caller ()
  (let ((base 100))
    (add-base 5)))

(format (standard-output) "~D~%" (caller))
