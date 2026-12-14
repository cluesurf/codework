;;; -*- lexical-binding: t; -*-

(let* ((address "Line 1
Line 2")
       (lines (split-string address "\n")))
  (princ (format "%s\n" address))
  (princ (format "lines=%d\n" (length lines))))
