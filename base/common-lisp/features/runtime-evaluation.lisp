;; READ-FROM-STRING and EVAL parse and evaluate runtime-constructed source text.
(defun eval-source (source)
  (eval (read-from-string source)))

(let ((expr (format nil "(* ~D ~D)" 6 7)))
  (format t "~A -> ~A~%" expr (eval-source expr))
  (format t "~A~%" (eval-source "(+ 10 (* 5 2))")))
