;; ANSI Common Lisp does not require tail-call elimination across all runtimes,
;; so a portable trampoline guarantees constant stack usage everywhere.
(defun trampoline (thunk)
  (loop while (functionp thunk)
        do (setf thunk (funcall thunk)))
  thunk)

(defun sum-to (n acc)
  (if (zerop n)
      acc
      (lambda () (sum-to (1- n) (+ acc n)))))

(format t "~A~%" (trampoline (sum-to 100000 0)))
