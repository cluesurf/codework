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
  (let ((limit (if positional (parse-integer (car positional)) 1000000))
        (count 0)
        (last-prime 0)
        (total 0))
    (dotimes (i iterations)
      (declare (ignore i))
      (multiple-value-setq (count last-prime total) (sieve-primes limit)))
    (format t "~D ~D ~D~%" count last-prime total)
    (finish-output)))
