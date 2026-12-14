(defmodule runtime-evaluation
  (export (eval-string 1) (demo 0)))

(defun eval-string (source)
  (let (((tuple 'ok (cons form _)) (lfe_io:read_string source)))
    (lfe_eval:expr form)))

(defun demo ()
  (tuple (eval-string "(* 6 7)")
         (eval-string "(+ 10 (* 5 2))")))
