(defmodule multiline-strings
  (export (address 0) (demo 0)))

(defun address ()
  "Line 1
Line 2")

(defun demo ()
  (let ((lines (string:split (address) "\n" 'all)))
    (tuple lines (length lines))))
