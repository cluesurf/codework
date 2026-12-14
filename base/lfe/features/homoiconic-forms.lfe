(defmodule homoiconic-forms
  (export (demo 0)))

(defun demo ()
  (let* ((form '(+ 2 3))
         (op (car form))
         (transformed (cons '* (cdr form)))
         (result (lfe_eval:expr transformed)))
    (tuple op transformed result)))
