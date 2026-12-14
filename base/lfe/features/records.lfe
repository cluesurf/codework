(defmodule records
  (export (summary 1) (demo 0)))

(defrecord book title pages)

(defun summary (entry)
  (lists:flatten
    (io_lib:format "~s (~p pages)"
                   (list (book-title entry) (book-pages entry)))))

(defun demo ()
  (summary (make-book title "SICP" pages 657)))
