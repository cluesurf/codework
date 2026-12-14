(defmodule literal-patterns
  (export (http-label 1) (demo 0)))

(defun http-label
  ((200) "ok")
  ((404) "not_found")
  ((500) "server_error")
  ((_) "other"))

(defun demo ()
  (list (http-label 200)
        (http-label 404)
        (http-label 418)))
