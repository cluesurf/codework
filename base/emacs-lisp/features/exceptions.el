;;; -*- lexical-binding: t; -*-

(defun parse-positive (text)
  (let ((value (string-to-number text)))
    (unless (and (string-match-p "\\`[+-]?[0-9]+\\'" text)
                 (> value 0))
      (error "Expected positive integer, got %s" text))
    value))

(defun safe-positive (text)
  (condition-case nil
      (parse-positive text)
    (error 0)))

(princ (format "%d\n" (safe-positive "12")))
(princ (format "%d\n" (safe-positive "-4")))
