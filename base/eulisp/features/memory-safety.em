(defmodule memory-safety
  (syntax (syntax-0)
   import (level-0))

  (defun sum-slice (values start end)
    (letfuns ((loop (i acc)
                (if (>= i end) acc (loop (+ i 1) (+ acc (element values i))))))
      (loop start 0)))

  (deflocal items #(10 20 30))
  (deflocal total (sum-slice items 0 (size items)))
  (setter element items 1 25)
  (print (list total (element items 1))))
