;; Default Common Lisp reader upcases unescaped symbols, so mixed-case
;; spellings resolve to the same binding.
(defun run-counter ()
  (let ((TotalCount 0))
    (incf totalcount)
    (incf totalcount)
    TOTALCOUNT))

(format t "~A~%" (run-counter))
