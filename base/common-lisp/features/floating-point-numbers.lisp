(defun circle-area (radius)
  (* pi radius radius))

(format t "area: ~,15F~%" (circle-area 2.5d0))
;; ANSI Common Lisp signals division-by-zero on 1.0/0.0 and 0.0/0.0 by default.
(dolist (pair '((1.0d0 0.0d0) (0.0d0 0.0d0)))
  (handler-case
      (format t "~A / ~A -> ~A~%" (first pair) (second pair)
              (/ (first pair) (second pair)))
    (arithmetic-error (err)
      (format t "~A / ~A -> signaled ~A~%" (first pair) (second pair)
              (type-of err)))))
