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

(defun read-file-bytes (path)
  (with-open-file (stream path :direction :input :element-type '(unsigned-byte 8))
    (let* ((len (file-length stream))
           (buf (make-array len :element-type '(unsigned-byte 8))))
      (read-sequence buf stream)
      buf)))

(multiple-value-bind (positional iterations) (parse-args ext:*args*)
  (let* ((input-path (car positional))
         (top-n (if (cdr positional) (parse-integer (cadr positional)) 10))
         (raw-bytes (read-file-bytes input-path))
         (lines '()))
    (dotimes (i iterations)
      (declare (ignore i))
      (setf lines (count-words raw-bytes top-n)))
    (dolist (line lines)
      (write-line line))
    (finish-output)))
