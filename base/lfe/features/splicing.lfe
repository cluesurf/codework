(defmodule splicing
  (export (wrap-middle 1) (demo 0)))

(defun wrap-middle (middle)
  `(1 ,@middle 5))

(defun demo ()
  (tuple (wrap-middle '(2 3 4))
         (wrap-middle '())))
