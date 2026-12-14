;;; -*- lexical-binding: t; -*-

(let* ((value "42")
       (value (string-to-number value))
       (value (* value 2)))
  (princ (format "%d\n" value)))
