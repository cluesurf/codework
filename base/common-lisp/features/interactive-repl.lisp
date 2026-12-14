;; Interactive REPL session:
;; CL-USER> (defparameter *x* 21)
;; *X*
;; CL-USER> (* *x* 2)
;; 42
(with-input-from-string (in "(defparameter *x* 21) (* *x* 2)")
  (loop with result = nil
        for form = (read in nil :eof)
        until (eq form :eof)
        do (setf result (eval form))
        finally (format t "~A~%" result)))
