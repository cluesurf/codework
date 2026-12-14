(defmodule json_parser
  (export (parse 1)))

(defun parse (_text)
  "json_ok")

(defmodule toml_parser
  (export (parse 1)))

(defun parse (_text)
  "toml_ok")

(defmodule import-aliases
  (export (demo 0))
  (import
    (rename json_parser ((parse 1) parse-json))
    (rename toml_parser ((parse 1) parse-toml))))

(defun demo ()
  (tuple (parse-json "{}")
         (parse-toml "a = 1")))
