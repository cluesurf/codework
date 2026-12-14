(defmodule nested-block-comments
  (export (active-value 0)))

(defun active-value ()
  #| Outer block comment disabling old computation:
     #| Inner block comment around a disabled expression:
        (+ 1 2 3)
     |#
     (erlang:error 'never-compiled)
  |#
  42)
