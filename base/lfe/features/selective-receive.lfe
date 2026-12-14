(defmodule selective-receive
  (export (receive-high-then-low 0)))

(defun receive-high-then-low ()
  (! (self) (tuple "low" 1))
  (! (self) (tuple "high" 9))
  (let* ((high (receive ((tuple "high" value) value)))
         (low (receive ((tuple "low" value) value))))
    (list high low)))
