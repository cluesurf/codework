;;; -*- lexical-binding: t; -*-
(require 'cl-lib)

(cl-defun connect (&key host port tls)
  (format "%s://%s:%d" (if tls "https" "http") host port))

(princ (format "%s\n"
               (connect :tls t :port 443 :host "example.com")))
