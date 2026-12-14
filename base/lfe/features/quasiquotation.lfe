(defmodule quasiquotation
  (export (demo 0)))

(defun demo ()
  (let* ((scale 3)
         (form `(* ,scale x))
         (result (lfe_eval:expr `(let ((x 5)) ,form))))
    (tuple form result)))
