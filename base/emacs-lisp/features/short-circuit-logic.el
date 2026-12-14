;;; -*- lexical-binding: t; -*-

(defvar probe-count 0)

(defun probe-side-effect ()
  (setq probe-count (1+ probe-count))
  t)

(defun safe-divides (divisor dividend)
  (and (/= divisor 0)
       (= (% dividend divisor) 0)))

(let ((divisible (safe-divides 0 10))
      (short-circuited (or t (probe-side-effect))))
  (princ (format "safe-divides=%S or=%S probe-count=%d\n"
                 divisible short-circuited probe-count)))
