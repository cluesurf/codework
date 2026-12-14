;; Uses the standard cl-interpol library for inline string interpolation.
(eval-when (:compile-toplevel :load-toplevel :execute)
  (asdf:load-system :cl-interpol)
  (cl-interpol:enable-interpol-syntax))

(defun format-status (name unread-count)
  #?"Hello, ${name} (${unread-count} unread)")

(format t "~S~%" (format-status "Ada" 3))
