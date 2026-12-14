(defun add-one (x) (+ x 1))
(defun square (x) (* x x))

(let ((ops (list (function add-one) (function square)))
      (val 3))
  (for ((rest ops (cdr rest)))
       ((null rest) (format (standard-output) "~D~%" val))
    (setq val (funcall (car rest) val))))
