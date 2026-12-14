;; Vertical bars escape arbitrary names and preserve exact case,
;; keeping |class| distinct from CL:CLASS.
(defun read-escaped ()
  (let ((|class| "widget"))
    |class|))

(format t "~S~%" (read-escaped))
(format t "symbol-name: ~S~%" (symbol-name '|class|))
