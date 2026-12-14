(defun apply-twice (fn value)
  (funcall fn (funcall fn value)))

(apply-twice (lambda (x) (+ x 3)) 4)
