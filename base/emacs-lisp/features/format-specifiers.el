;;; -*- lexical-binding: t; -*-

(defun format-row (label value)
  (let ((row (format "%-6s=%.2f" label value)))
    row))

(princ (format "%s\n" (format-row "pi" 3.14159)))
(princ (format "%s\n" (format-row "e" 2.71828)))
