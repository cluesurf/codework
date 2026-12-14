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

(defun read-lines (path)
  (with-open-file (stream path :direction :input)
    (loop for line = (read-line stream nil nil)
          while line collect line)))

(multiple-value-bind (positional iterations) (parse-args ext:*args*)
  (let ((input-lines (read-lines (car positional)))
        (output '()))
    (dotimes (i iterations)
      (declare (ignore i))
      (setf output (evaluate-lines input-lines)))
    (dolist (line output)
      (write-line line))
    (finish-output)))
