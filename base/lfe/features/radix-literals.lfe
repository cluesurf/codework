(defmodule radix-literals
  (export (demo 0)))

(defun demo ()
  (let ((bin #b101010)
        (oct #o52)
        (hex #x2A))
    (tuple bin
           oct
           hex
           (andalso (=:= bin oct) (=:= oct hex)))))
