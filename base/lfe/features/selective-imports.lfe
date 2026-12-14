(defmodule stats
  (export (min 2) (max 2) (abs 1)))

(defun min (a b) (if (=< a b) a b))
(defun max (a b) (if (>= a b) a b))
(defun abs (n) (if (< n 0) (- n) n))

(defmodule selective-imports
  (export (bounds 2) (demo 0))
  (import (from stats (min 2) (max 2))))

(defun bounds (a b)
  ;; Only stats:min/2 and stats:max/2 are imported; stats:abs/1 stays unimported.
  (tuple (min a b) (max a b)))

(defun demo ()
  (bounds 3 7))
