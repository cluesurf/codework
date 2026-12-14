(defun add-one (x) (+ x 1))
(defun square (x) (* x x))

(defun apply-all (operations initial)
  (reduce (lambda (acc fn) (funcall fn acc))
          operations
          :initial-value initial))

(let ((pipeline (list #'add-one #'square)))
  (format t "~A~%" (apply-all pipeline 3)))
