(defmodule lightweight-processes
  (export (sum-spawned-products 0)))

(defun sum-spawned-products ()
  (let ((parent (self)))
    (spawn (lambda () (! parent (tuple 'left (* 6 7)))))
    (spawn (lambda () (! parent (tuple 'right (* 3 5)))))
    (let ((left (receive ((tuple 'left v) v)))
          (right (receive ((tuple 'right v) v))))
      (+ left right))))
