(defun eval-source (source)
  (let ((form (read-from-string source)))
    (eval form)))

(eval-source "(* 6 7)")
