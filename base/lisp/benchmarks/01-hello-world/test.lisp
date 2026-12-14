(load (merge-pathnames "code.lisp" *load-truename*))

(defun parse-iterations (args)
  (let ((iterations 1)
        (rest args))
    (loop while rest do
      (cond
        ((and (string= (car rest) "--iterations") (cdr rest))
         (setf iterations (max 1 (parse-integer (cadr rest))))
         (setf rest (cddr rest)))
        (t (setf rest (cdr rest)))))
    iterations))

(let ((iterations (parse-iterations ext:*args*))
      (message ""))
  (dotimes (i iterations)
    (declare (ignore i))
    (setf message (greet)))
  (write-line message)
  (finish-output))
