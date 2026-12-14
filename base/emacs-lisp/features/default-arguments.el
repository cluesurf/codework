;;; -*- lexical-binding: t; -*-

(defun greet (name &optional punctuation)
  (let ((ending (or punctuation "!")))
    (format "Hello, %s%s" name ending)))

(princ (format "%s\n" (greet "Ada")))
(princ (format "%s\n" (greet "Ada" "?")))
