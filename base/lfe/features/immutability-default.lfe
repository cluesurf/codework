(defmodule immutability-default
  (export (demo 0)))

(defun demo ()
  (let* ((base 10)
         (next (+ base 5))
         (counter (counters:new 1 '())))
    (counters:add counter 1 1)
    (counters:add counter 1 1)
    (tuple base next (counters:get counter 1))))
