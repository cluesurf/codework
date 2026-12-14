(defmodule shift-operators
  (export (demo 0)))

(defun demo ()
  (let ((left-shifted (bsl 3 2))
        (arith-right (bsr -16 2))
        (logical-right (bsr (band -16 #xFFFFFFFF) 2)))
    (tuple left-shifted arith-right logical-right)))
