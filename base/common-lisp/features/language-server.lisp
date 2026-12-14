;; alive-lsp / cl-lsp reads FTYPE declarations and docstrings to report
;; hover signature (function (string) string) and go-to-definition for GREET.
(declaim (ftype (function (string) string) greet))

(defun greet (name)
  "Return a greeting string for NAME."
  (format nil "Hello, ~A!" name))

(format t "~S~%" (greet "Ada"))
