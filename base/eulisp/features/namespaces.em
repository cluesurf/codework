(defmodule csv
  (syntax (syntax-0) import (level-0) export (format))
  (defun format (x) (fmt "~a," x)))

(defmodule tsv
  (syntax (syntax-0) import (level-0) export (format))
  (defun format (x) (fmt "~a\t" x)))

(defmodule main
  (syntax (syntax-0)
   import (level-0
           (rename ((format csv-format)) csv)
           (rename ((format tsv-format)) tsv)))
  (print (list (csv-format "ada") (tsv-format "ada"))))
