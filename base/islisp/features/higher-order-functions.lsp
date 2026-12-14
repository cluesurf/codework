(defun apply-twice (fn value)
  (funcall fn (funcall fn value)))

(format (standard-output) "~D~%"
        (apply-twice (lambda (x) (+ x 3)) 4))
