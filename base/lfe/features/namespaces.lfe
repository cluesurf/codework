(defmodule csv
  (export (format 1)))

(defun format (items)
  (lists:flatten (lists:join "," items)))

(defmodule tsv
  (export (format 1)))

(defun format (items)
  (lists:flatten (lists:join "\t" items)))

(defmodule namespaces
  (export (main 0)))

(defun main ()
  (tuple (csv:format '("a" "b"))
         (tsv:format '("a" "b"))))
