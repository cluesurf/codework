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

(defun read-file-string (path)
  (with-open-file (stream path :direction :input)
    (let ((out (make-string-output-stream)))
      (loop for line = (read-line stream nil nil)
            while line do
              (write-string line out)
              (write-char #\Newline out))
      (get-output-stream-string out))))

(multiple-value-bind (positional iterations) (parse-args ext:*args*)
  (let ((content (read-file-string (car positional)))
        (lines '()))
    (multiple-value-bind (size left right) (parse-matrices content)
      (dotimes (i iterations)
        (declare (ignore i))
        (setf lines (multiply-matrices size left right)))
      (dolist (line lines)
        (write-line line))
      (finish-output))))
