(defmodule dynamic-typing
  (export (dynamic-sequence 0)))

(defun dynamic-sequence ()
  (let* ((slot 10)
         (sum (+ slot 5))
         (slot "ten")
         (len (length slot)))
    (list sum len)))
