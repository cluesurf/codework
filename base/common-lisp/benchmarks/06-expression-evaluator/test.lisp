(load (merge-pathnames "code.lisp" *load-truename*))

(defun main ()
  (let ((args (cdr sb-ext:*posix-argv*)))
    (when (< (length args) 1)
      (format *error-output* "Usage: test.lisp <input_file>~%")
      (sb-ext:exit :code 1))
    (with-open-file (stream (first args) :direction :input :external-format :utf-8)
      (loop for raw = (read-line stream nil nil)
            while raw do
        (let ((line (trim-ws raw)))
          (when (and (> (length line) 0) (char/= (char line 0) #\#))
            (write-line (evaluate-line line)))))))
  (finish-output))

(main)
