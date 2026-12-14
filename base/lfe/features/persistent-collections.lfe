(defmodule persistent-collections
  (export (derive-version 2) (demo 0)))

;; BEAM lists are immutable persistent structures; deriving a new list leaves base intact.
(defun derive-version (base extra)
  (let ((next (++ base (list extra))))
    (tuple base next)))

(defun demo ()
  (derive-version '(1 2 3) 4))
