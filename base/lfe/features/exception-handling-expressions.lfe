(defmodule exception-handling-expressions
  (export (parse-or-default 2) (demo 0)))

(defun parse-or-default (text fallback)
  (try
    (list_to_integer text)
    (catch
      ((tuple 'error 'badarg _) fallback))))

(defun demo ()
  (tuple (parse-or-default "42" 0)
         (parse-or-default "bad" 0)))
