;; BeamAsm compiles loaded BEAM bytecode directly to native machine code.
(defmodule just-in-time-compilation
  (export (sum-step 1) (demo 0)))

(defun sum-step (n)
  (sum-step n 0))

(defun sum-step
  ((0 acc) acc)
  ((n acc) (when (> n 0))
   (sum-step (- n 1) (+ acc n))))

(defun demo ()
  (tuple (sum-step 100000)
         (erlang:system_info 'emu_flavor)))
