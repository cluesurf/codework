;;; -*- lexical-binding: t; -*-

(defconst max-retries 3
  "Maximum number of retry attempts.")

(defun total-attempts (extra)
  (+ max-retries extra))

(princ (format "%d\n" (total-attempts 2)))
