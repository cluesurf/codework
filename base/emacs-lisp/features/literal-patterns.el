;;; -*- lexical-binding: t; -*-

(defun http-label (code)
  (pcase code
    (200 "ok")
    (404 "not_found")
    (500 "server_error")
    (_ "other")))

(princ (format "%s %s %s\n"
               (http-label 200)
               (http-label 404)
               (http-label 418)))
