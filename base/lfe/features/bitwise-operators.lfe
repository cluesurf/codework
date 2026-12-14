(defmodule bitwise-operators
  (export (demo 0)))

(defun demo ()
  (let ((mask-a #b1100)
        (mask-b #b1010))
    (tuple (band mask-a mask-b)
           (bor mask-a mask-b)
           (bxor mask-a mask-b)
           (band (bnot mask-a) #b1111))))
