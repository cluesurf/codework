(load (merge-pathnames "code.lisp" *load-truename*))

(defun parse-args (args)
  (let ((positional '())
        (iterations 1)
        (rest args))
    (loop while rest do
      (cond
        ((and (string= (car rest) "--iterations") (cdr rest))
         (setf iterations (max 1 (parse-integer (cadr rest))))
         (setf rest (cddr rest)))
        (t
         (push (car rest) positional)
         (setf rest (cdr rest)))))
    (values (nreverse positional) iterations)))

(multiple-value-bind (positional iterations) (parse-args ext:*args*)
  (let ((max-depth (if positional (parse-integer (car positional)) 14))
        (lines '()))
    (dotimes (i iterations)
      (declare (ignore i))
      (setf lines (run-binary-trees max-depth)))
    (dolist (line lines)
      (write-line line))
    (finish-output)))
