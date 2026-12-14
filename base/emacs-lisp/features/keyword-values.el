;;; -*- lexical-binding: t; -*-

(let ((config '(:host "localhost" :port 8080)))
  (princ (format "port=%d\n" (plist-get config :port)))
  (princ (format "keywordp=%S same=%S\n"
                 (keywordp :port)
                 (eq :port :port))))
