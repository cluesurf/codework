(defmodule lexical-scope
  (export (demo 0)))

(defun invoke-with-local-base (add-base)
  (let ((base 100))
    ;; Caller's local base=100 does not override add-base's lexical base=10.
    (tuple (funcall add-base 5) base)))

(defun demo ()
  (let* ((base 10)
         (add-base (lambda (x) (+ x base))))
    (invoke-with-local-base add-base)))
