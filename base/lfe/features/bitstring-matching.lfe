(defmodule bitstring-matching
  (export (decode 1) (demo 0)))

(defun decode
  (((binary (version (size 4))
            (flags (size 4))
            (len (size 8))
            (payload (size 8))))
   (tuple version flags len payload)))

(defun demo ()
  (tuple (decode #B(#x63 #x01 #xFF))
         (decode #B(#x40 #x02 #x0A))))
