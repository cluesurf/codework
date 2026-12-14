#!/usr/bin/env -S sbcl --script
;; Both SBCL (--script) and CLISP ignore line 1 when it starts with #!.
(defun main ()
  (format t "ok~%"))

(main)
