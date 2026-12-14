;; Functions accept other functions as arguments and invoke them with FUNCALL.
(defun apply-twice (fn value)
  (funcall fn (funcall fn value)))

(format t "~A~%" (apply-twice (lambda (x) (+ x 3)) 4))
(format t "~A~%" (apply-twice (lambda (x) (* x 2)) 3))
