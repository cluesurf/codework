;;; -*- lexical-binding: t; -*-
;; Top-level forms execute sequentially without a main function.

(defvar total (* 6 7))

(princ (format "%d\n" total))
