;;; -*- lexical-binding: t; -*-

(defun sum-all (&rest values)
  (apply #'+ values))

(princ (format "%d\n" (sum-all 1 2 3 4)))
(princ (format "%d\n" (sum-all)))
